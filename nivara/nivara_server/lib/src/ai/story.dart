import 'dart:convert';
import 'dart:io';
import 'games.dart';
import 'local_preview.dart';
import 'review.dart';

/// Inject server secrets only. The preview consent gate runs before this call.
Extractor openRouterExtractor({required String key, required String model}) {
  return (instruction, data) async {
    if (key.trim().isEmpty || model.trim().isEmpty) {
      throw StateError('Provider unavailable');
    }
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
    try {
      return await (() async {
        final request = await client.postUrl(
          Uri.https('openrouter.ai', '/api/v1/chat/completions'),
        );
        request.followRedirects = false;
        request.headers.contentType = ContentType.json;
        request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $key');
        request.add(
          utf8.encode(
            jsonEncode({
              'model': model,
              'temperature': 0,
              'messages': [
                {'role': 'system', 'content': instruction},
                {'role': 'user', 'content': data},
              ],
            }),
          ),
        );
        final response = await request.close();
        if (response.statusCode != 200) {
          throw StateError('Provider unavailable');
        }
        final bytes = <int>[];
        await for (final chunk in response) {
          if (bytes.length + chunk.length > 512000) {
            throw const FormatException();
          }
          bytes.addAll(chunk);
        }
        return jsonDecode(
              utf8.decode(bytes),
            )['choices'][0]['message']['content']
            as String;
      })().timeout(const Duration(seconds: 18));
    } finally {
      client.close(force: true);
    }
  };
}

/// Keep this snapshot server-side. Only call approve after authenticated review.
/// Member 3 persists the returned facts and increments the album version.
class StoryReview {
  final String _patient;
  final int _version;
  final Preview review;
  StoryReview._(this._patient, this._version, this.review);
  factory StoryReview.local(Album album, String paragraph, String transcript) {
    final source = [paragraph, transcript].join('\n').trim();
    return StoryReview._(
      album.patient,
      album.version,
      source.isEmpty || source.length > 8000
          ? (
              candidates: <Candidate>[],
              status: 'Enter between 1 and 8,000 characters.',
            )
          : localPreview(source, const []),
    );
  }
  static Future<StoryReview> extract(
    Album album,
    String paragraph, {
    required bool providerConsent,
    required Extractor provider,
    String transcript = '',
    required Iterable<Candidate> existing,
  }) async {
    final result = await preview(
      paragraph,
      transcript: transcript,
      consent: providerConsent,
      provider: provider,
      scopedExisting: existing,
    );
    final source = [paragraph, transcript].join('\n').trim();
    final fallback =
        providerConsent &&
        source.isNotEmpty &&
        source.length <= 8000 &&
        result.status == 'Extraction unavailable • manual review';
    return StoryReview._(
      album.patient,
      album.version,
      fallback ? localPreview(source, existing) : result,
    );
  }

  List<Fact> approve(
    Album current, {
    required Set<int> accepted,
    required Set<int> includeInGames,
    required Set<String> eligiblePhotos,
    Map<int, String> confirmedPhotos = const {},
    Map<int, Map<String, String>> corrections = const {},
    Map<int, List<String>> correctedItems = const {},
  }) {
    if (current.patient != _patient || current.version != _version) {
      throw StateError('Review expired');
    }
    if (accepted.any((i) => i < 0 || i >= review.candidates.length) ||
        !accepted.containsAll({
          ...includeInGames,
          ...confirmedPhotos.keys,
          ...corrections.keys,
          ...correctedItems.keys,
        }) ||
        !eligiblePhotos.containsAll(confirmedPhotos.values)) {
      throw StateError('Invalid review');
    }
    final facts = <Fact>[];
    final seen = <String>{};
    for (final i in accepted) {
      final raw = review.candidates[i];
      final c = raw.correct(
        corrections[i] ?? raw.fields,
        [],
        correctedItems: correctedItems[i],
      );
      final f = c.fields;
      if (!seen.add('${c.kind}/${normalized(f['name']!)}')) {
        throw StateError('Resolve duplicate entries');
      }
      facts.add(
        Fact(
          _patient,
          c.kind,
          f['name']!,
          approved: true,
          included: includeInGames.contains(i),
          photo: confirmedPhotos[i],
          date: f['date'],
          relationship: f['relationship'],
          location: c.kind == Kind.event ? f['place'] : f['usualLocation'],
          items: c.items,
          aliases: [if (f['familiarName'] case final String name) name],
        ),
      );
    }
    return List.unmodifiable(facts);
  }
}

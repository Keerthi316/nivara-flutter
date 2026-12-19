import 'review.dart';

/// Conservative English patterns. All returned values must occur in the
/// original evidence and must pass the same validation as provider output.
Preview localPreview(String source, Iterable<Candidate> existing) {
  final rows = <Candidate>[];
  final person = RegExp(
    r'\b(?:my|her|his) (husband|wife|son|daughter|granddaughter|grandson|mother|father|sister|brother|friend) (?:is |named )?([A-Za-z]+(?: [A-Z][a-z]+)?)(?=,|$| and )',
    caseSensitive: false,
  );
  final object = RegExp(
    r'\b(?:my|her|his) ([^,]{1,70}?) (?:in|on|inside|under) (?:the |my |a )?([^,]{1,90}?)(?=,|$| and my )',
    caseSensitive: false,
  );
  final date = RegExp(r'\b\d{4}-\d{2}-\d{2}\b');
  for (final raw in source.split(RegExp(r'[.!?;\n]+'))) {
    final line = raw.trim();
    if (line.isEmpty || rows.length >= 50) continue;
    void add(String kind, String name, Map<String, dynamic> fields) {
      if (name.isEmpty || rows.length >= 50) return;
      try {
        rows.add(
          Candidate.parse(
            {
              'kind': kind,
              'fields': {'name': name, ...fields},
              'excerpt': line,
              'confidence': 0.0,
            },
            source,
            [...existing, ...rows],
          ),
        );
      } on FormatException {
        // A malformed item must not discard unrelated review candidates.
      }
    }

    for (final m in person.allMatches(line)) {
      add('person', m[2]!, {'relationship': m[1]});
    }
    final dates = date.allMatches(line).toList();
    if (dates.length == 1) {
      final d = dates.single;
      if (exactDate(d[0]) == null) continue;
      final before = line
          .substring(0, d.start)
          .replaceFirst(
            RegExp(r'\s*(?:(?:was|is) )?on\s*$', caseSensitive: false),
            '',
          )
          .trim();
      final after = line.substring(d.end).replaceFirst(RegExp(r'^[, ]+'), '');
      final place =
          RegExp(
            r'\b(?:in|at) (?:the )?([^,]{1,60}?)(?=,| and | was |$)',
          ).firstMatch(after)?[1] ??
          RegExp(r'\binto (?:our |the )?(.+)$').firstMatch(before)?[1];
      final title = before.isNotEmpty ? before : after.split(' and made ').last;
      add('event', title, {'date': d[0], if (place != null) 'place': place});
      continue;
    }
    if (RegExp(
      r'\b(?:keep|keeps|store|stores|put|puts)\b',
      caseSensitive: false,
    ).hasMatch(line)) {
      for (final m in object.allMatches(line)) {
        add('object', m[1]!, {'usualLocation': m[2]});
      }
    }
    final activity = RegExp(
      r'^(.{1,80}?) is .{1,120}?, (?:and )?(?:(?:I|she|he) uses?|with) (.+)$',
      caseSensitive: false,
    ).firstMatch(line);
    if (activity != null) {
      final items = activity[2]!
          .split(RegExp(r',\s*(?:and )?|\s+and\s+'))
          .map((s) => s.trim().replaceFirst(RegExp(r'^(a|an|the) '), ''))
          .where((s) => s.isNotEmpty)
          .toList();
      add(
        line.toLowerCase().contains('routine') ? 'routine' : 'interest',
        activity[1]!,
        {'items': items},
      );
    }
  }
  return (
    candidates: List<Candidate>.unmodifiable(rows),
    status: rows.isEmpty
        ? 'No local matches. Add memories manually.'
        : 'Local rules • Check each suggestion before approving.',
  );
}

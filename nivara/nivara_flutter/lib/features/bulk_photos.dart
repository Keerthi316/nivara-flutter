part of '../app/app.dart';

String _photoKey(String value) => value
    .toLowerCase()
    .replaceAll(RegExp(r'[^\p{L}\p{N}\p{M}]+', unicode: true), ' ')
    .trim();

/// Only suggest a unique match. Never assign a dated event to a person or object.
Memory? matchMemoryPhoto(String filename, List<Memory> memories) {
  final base = filename
      .replaceFirst(RegExp(r'^scaled_', caseSensitive: false), '')
      .replaceFirst(RegExp(r'\.jpe?g$', caseSensitive: false), '');
  final date = RegExp(r'^(\d{4}-\d\d-\d\d)(?:\D|$)').firstMatch(base)?[1];
  final key = _photoKey(base);
  if (key.isEmpty) return null;
  if (date != null) {
    final events = memories
        .where((m) => m.kind == 'Stories' && m.date == date)
        .toList();
    if (events.length == 1) return events.single;
    final title = _photoKey(base.substring(10));
    final exact = events.where((m) => _photoKey(m.name) == title).toList();
    return exact.length == 1 ? exact.single : null;
  }
  final parts = base.split(RegExp(r'\s+[-–—]\s+'));
  final hits = memories.where((m) {
    final name = _photoKey(m.name);
    if (name.isEmpty) return false;
    if (name == key) return true;
    if (m.kind != 'People') return false;
    if (m.relation.isNotEmpty && _photoKey('${m.name} ${m.relation}') == key) {
      return true;
    }
    return parts.length == 2 &&
        _photoKey(parts.first) == name &&
        (m.relation.isEmpty || _photoKey(parts.last) == _photoKey(m.relation));
  }).toList();
  return hits.length == 1 ? hits.single : null;
}

class _PhotoChoice {
  final String filename;
  final Uint8List? bytes;
  int? id;
  String? error;
  bool saved = false;
  _PhotoChoice(this.filename, this.bytes, this.id, {this.error});
}

class BulkPhotos extends StatefulWidget {
  const BulkPhotos({super.key, this.pick});
  final Future<List<XFile>> Function()? pick;
  @override
  State<BulkPhotos> createState() => _BulkPhotosState();
}

class _BulkPhotosState extends State<BulkPhotos> {
  late final patient = context.model.id;
  late final memories = context.model.repo.memories
      .where((m) => m.id != null)
      .toList();
  final rows = <_PhotoChoice>[];
  bool busy = false;
  String? message;
  List<_PhotoChoice> get ready =>
      rows.where((r) => !r.saved && r.id != null && r.bytes != null).toList();
  bool duplicate(_PhotoChoice r) =>
      r.id != null && rows.any((other) => other != r && other.id == r.id);

  Future<void> choose() async {
    if (busy) return;
    setState(() {
      busy = true;
      message = null;
    });
    try {
      final files =
          await (widget.pick?.call() ??
              ImagePicker().pickMultiImage(
                maxWidth: 1024,
                maxHeight: 1024,
                imageQuality: 85,
                requestFullMetadata: false,
              ));
      if (files.isEmpty || !mounted) return;
      if (files.length > 30) {
        message = 'Choose up to 30 photos at a time.';
        return;
      }
      final pending = <_PhotoChoice>[];
      for (final file in files) {
        if (!mounted) return;
        try {
          final bytes = await file.readAsBytes();
          if (bytes.length < 3 ||
              bytes.length > 1048576 ||
              bytes[0] != 255 ||
              bytes[1] != 216 ||
              bytes[2] != 255) {
            pending.add(
              _PhotoChoice(
                file.name,
                null,
                null,
                error: 'Choose a JPEG up to 1 MiB.',
              ),
            );
            continue;
          }
          final match = matchMemoryPhoto(file.name, memories);
          pending.add(_PhotoChoice(file.name, bytes, match?.id));
        } catch (_) {
          pending.add(
            _PhotoChoice(
              file.name,
              null,
              null,
              error: 'Could not read this photo.',
            ),
          );
        }
      }
      rows
        ..clear()
        ..addAll(pending);
    } catch (_) {
      message = 'Could not open the photo picker. Please try again.';
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> save() async {
    final selected = ready;
    if (busy || selected.isEmpty || selected.any(duplicate)) return;
    final m = context.model;
    if (!await confirm(
          context,
          'Save ${selected.length} photos for ${m.name}? This replaces any photos already on the selected memories. Unassigned files are skipped.',
        ) ||
        !mounted) {
      return;
    }
    setState(() {
      busy = true;
      message = null;
    });
    var count = 0;
    try {
      for (final row in selected) {
        if (!mounted || !m.caregiver || m.id != patient) break;
        try {
          await client.care.photo(
            patient,
            row.id!,
            'jpg',
            ByteData.sublistView(row.bytes!),
          );
          row.saved = true;
          row.error = null;
          count++;
        } catch (e) {
          row.error = problem(e);
        }
        if (mounted) setState(() {});
      }
      if (!mounted) return;
      message = 'Saved $count of ${selected.length} selected photos.';
      if (count > 0 && m.caregiver && m.id == patient) {
        try {
          await m.reload();
        } catch (_) {
          message = '$message Refresh Memories to see the updates.';
        }
      }
      if (count < selected.length) {
        message = '$message Check the marked files and retry.';
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Widget review(BuildContext c, _PhotoChoice row) {
    final memory = memories.where((m) => m.id == row.id).firstOrNull;
    return panel(c, [
      Row(
        children: [
          if (row.bytes != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.memory(
                row.bytes!,
                width: 84,
                height: 84,
                fit: BoxFit.contain,
                cacheWidth: 200,
                errorBuilder: (_, error, stack) =>
                    const Icon(Icons.broken_image),
              ),
            ),
          const SizedBox(width: 12),
          Expanded(child: Text(row.filename)),
          if (row.saved) const Icon(Icons.check_circle, color: Colors.green),
        ],
      ),
      if (row.bytes != null)
        DropdownButton<int>(
          isExpanded: true,
          value: row.id ?? -1,
          items: [
            const DropdownMenuItem(
              value: -1,
              child: Text('Skip or choose a memory'),
            ),
            for (final m in memories)
              DropdownMenuItem(
                value: m.id,
                child: Text(
                  '${m.kind} · ${m.name}${m.date.isEmpty ? '' : ' · ${m.date}'}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: busy || row.saved
              ? null
              : (id) => setState(() {
                  row.id = id == -1 ? null : id;
                  row.error = null;
                }),
        ),
      if (row.error != null)
        Text(row.error!, style: TextStyle(color: c.colors.error))
      else if (row.saved)
        const Text('Saved')
      else if (duplicate(row))
        Text(
          'Two photos target this memory. Change or skip one.',
          style: TextStyle(color: c.colors.error),
        )
      else if (memory == null)
        const Text('Unassigned · skipped when saving')
      else if (!memory.included)
        const Text('Private · game access stays off')
      else if (memory.kind == 'Things')
        const Text('Check that this picture shows only an object.'),
    ]);
  }

  @override
  Widget build(BuildContext c) {
    final selected = ready;
    final conflict = selected.any(duplicate);
    final saved = rows.where((r) => r.saved).length;
    return PopScope(
      canPop: !busy,
      child: screen(
        c,
        'Bulk upload',
        [
          title(c, context.model.name),
          gap,
          if (memories.isEmpty)
            const Text(
              'Approve and save your story first, then return here to add photos.',
            )
          else ...[
            const Text(
              'Choose up to 30 JPEGs together. Names and event dates suggest matches. Check the photos and change any incorrect matches before saving.',
            ),
            button(
              c,
              rows.isEmpty ? 'Choose photos' : 'Choose a different batch',
              busy ? null : choose,
              icon: Icons.add_photo_alternate_outlined,
            ),
          ],
          gap,
          for (final row in rows) ...[review(c, row), gap],
        ],
        footer: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (busy) const LinearProgressIndicator(),
                if (message != null) Text(message!),
                if (rows.isNotEmpty) ...[
                  Text(
                    conflict
                        ? 'Resolve duplicate matches to save.'
                        : '${selected.length} selected · ${rows.length - selected.length - saved} skipped · $saved saved',
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: busy || conflict
                          ? null
                          : selected.isEmpty
                          ? (saved > 0 ? () => c.pop() : null)
                          : save,
                      child: Text(
                        selected.isEmpty && saved > 0
                            ? 'Done'
                            : 'Save ${selected.length} photos',
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

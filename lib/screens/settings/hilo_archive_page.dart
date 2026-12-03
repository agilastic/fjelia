import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../l10n/l10n_ext.dart';
import '../../providers/hilo_archive_provider.dart';
import '../../services/hilo_archive_store.dart' show HiloDecodedRecording;
import '../../widgets/app_widgets.dart';

/// Developer research controls. No BLE commands or production history writes.
class HiloArchivePage extends ConsumerStatefulWidget {
  const HiloArchivePage({super.key});
  @override
  ConsumerState<HiloArchivePage> createState() => _HiloArchivePageState();
}

class _HiloArchivePageState extends ConsumerState<HiloArchivePage> {
  bool _busy = false;

  /// Raw transfers decoded once the page is open (not while it builds:
  /// decoding tells the archive's listeners); the list follows.
  late Future<List<HiloDecodedRecording>> _recordings = Future(_decode);

  Future<List<HiloDecodedRecording>> _decode() async {
    final store = ref.read(hiloArchiveProvider);
    await store.decodeRecordings();
    return store.decodedRecordings();
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await runUiAction(context, action);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export(bool markdown) async {
    final store = ref.read(hiloArchiveProvider);
    final content = markdown
        ? await store.exportMarkdown()
        : const JsonEncoder.withIndent('  ').convert(await store.exportJson());
    final directory = await getTemporaryDirectory();
    final extension = markdown ? 'md' : 'json';
    final file = File(
      '${directory.path}/hilo_archive_${DateTime.now().microsecondsSinceEpoch}.$extension',
    );
    await file.writeAsString(content, flush: true);
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        sharePositionOrigin: box == null
            ? null
            : box.localToGlobal(Offset.zero) & box.size,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final archive = ref.watch(hiloArchiveProvider);
    return SheetPage(
      title: 'OpenOBPM · Hilo',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(context.l10n.hiloArchiveDescription),
          const SizedBox(height: 16),
          if (_busy) const LinearProgressIndicator(),
          if (archive.lastError case final String error)
            SelectableText(
              error,
              key: const ValueKey('hilo-archive-error'),
              style: const TextStyle(color: Colors.redAccent),
            ),
          ListTile(
            key: const ValueKey('hilo-export-json'),
            enabled: !_busy,
            leading: const Icon(Icons.archive_outlined),
            title: Text(context.l10n.hiloArchiveExportJson),
            onTap: () => _run(() => _export(false)),
          ),
          ListTile(
            key: const ValueKey('hilo-export-markdown'),
            enabled: !_busy,
            leading: const Icon(Icons.table_chart_outlined),
            title: Text(context.l10n.hiloArchiveExportMarkdown),
            onTap: () => _run(() => _export(true)),
          ),
          ListTile(
            key: const ValueKey('hilo-import-json'),
            enabled: !_busy,
            leading: const Icon(Icons.file_open_outlined),
            title: Text(context.l10n.hiloArchiveImportJson),
            onTap: () => _run(() async {
              final files = await FilePicker.pickFiles(
                type: FileType.custom,
                allowedExtensions: ['json'],
              );
              if (files.isEmpty) return;
              final text = await files.single.xFile.readAsString();
              final data = (jsonDecode(text) as Map).cast<String, dynamic>();
              await ref.read(hiloArchiveProvider).importJson(data);
            }),
          ),
          Text(
            context.l10n.hiloArchiveBackupHint,
            style: TextStyle(color: muted),
          ),
          // Developer research: technical English, like the page's title.
          const SectionLabel('Decoded recordings'),
          FutureBuilder(
            future: _recordings,
            builder: (context, snap) {
              if (snap.hasError) {
                return SelectableText(
                  '${snap.error}',
                  style: const TextStyle(color: Colors.redAccent),
                );
              }
              final list = snap.data;
              if (list == null) return const LinearProgressIndicator();
              if (list.isEmpty) {
                return Text(
                  'No raw recordings yet. They come when Fjelia syncs the '
                  'band before the Aktiia app does.',
                  style: TextStyle(color: muted),
                );
              }
              return Column(
                children: [
                  for (final d in list) _RecordingTile(d),
                  TextButton(
                    onPressed: () => setState(() => _recordings = _decode()),
                    child: const Text('Decode again'),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _RecordingTile extends StatelessWidget {
  const _RecordingTile(this.d);
  final HiloDecodedRecording d;

  @override
  Widget build(BuildContext context) {
    final r = d.recording;
    final local = r.start.toLocal();
    String two(int v) => v.toString().padLeft(2, '0');
    final when =
        '${two(local.day)}.${two(local.month)}. '
        '${two(local.hour)}:${two(local.minute)}';
    final pulse = d.pulse == null
        ? 'no clear pulse'
        : '${d.pulse!.bpm.round()} bpm '
              '(clarity ${d.pulse!.clarity.toStringAsFixed(2)})';
    final n = d.nearest;
    final hilo = n == null
        ? 'no Hilo result within 30 min'
        : 'Hilo ${n.systolic}/${n.diastolic}, ${n.heartRate} bpm'
              '${n.type == null ? '' : ' ${n.type}'}, '
              '${n.at.difference(r.start).inMinutes} min';
    return ListTile(
      key: ValueKey('hilo-recording-${d.id}'),
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        Icons.monitor_heart_outlined,
        color: d.pulse == null ? muted : null,
      ),
      title: Text(
        '$when · ${r.duration.inSeconds} s at ${r.sampleRateHz} Hz · $pulse',
      ),
      subtitle: Text(hilo),
    );
  }
}

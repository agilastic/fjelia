import 'package:fjelia_core/utils/log.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/offline_bp_service.dart';
import 'hilo_archive_provider.dart';

/// Offline blood pressure from the research archive's recordings; fitted
/// again when the archive changes. Nothing when it fails: the readings'
/// chart does not depend on it.
final offlineBpProvider = FutureProvider<OfflineBp>((ref) async {
  final store = ref.watch(hiloArchiveProvider);
  try {
    final bp = await offlineBpOf(store);
    log(
      '[OfflineBp] ${bp.estimates.length} estimates '
      'teacher=${bp.teacherPairs} cuff=${bp.cuffPairs}',
    );
    return bp;
  } catch (e) {
    log('[OfflineBp] failed: ${e.runtimeType}');
    return OfflineBp.none;
  }
});

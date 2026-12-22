import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/btwop_history_store.dart' show btwopHistoryDirectory;

/// Where the strap's raw archive lives. A provider so a test can point it at
/// a temporary folder.
final btwopDirectoryProvider = Provider<Future<Directory> Function()>(
  (ref) => btwopHistoryDirectory,
);

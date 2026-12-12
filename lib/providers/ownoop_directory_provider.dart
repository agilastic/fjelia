import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/ownoop_history_store.dart' show ownoopHistoryDirectory;

/// Where the strap's raw archive lives. A provider so a test can point it at
/// a temporary folder.
final ownoopDirectoryProvider = Provider<Future<Directory> Function()>(
  (ref) => ownoopHistoryDirectory,
);

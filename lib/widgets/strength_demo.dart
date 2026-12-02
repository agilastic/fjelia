import 'package:fjelia_ui/fjelia_ui.dart' show ExerciseDemo;
import 'package:flutter/material.dart';

import '../l10n/l10n_ext.dart';
import '../theme/activity_colors.dart';
import '../theme/fjelia_style.dart';
import 'app_widgets.dart';

export 'package:fjelia_ui/fjelia_ui.dart'
    show paintStrengthDemo, strengthDemoKeyTimes;

/// The looping demonstration of a built-in exercise in the phone's look;
/// the figures themselves are fjelia_ui's, shared with the Mac.
class StrengthExerciseDemo extends StatelessWidget {
  const StrengthExerciseDemo({
    super.key,
    required this.variantId,
    required this.name,
    this.height = 150,
    this.showCue = true,
  });
  final String variantId, name;
  final double height;
  final bool showCue;

  static bool has(String variantId) => ExerciseDemo.has(variantId);

  /// Ids of every exercise with a demonstration.
  static Iterable<String> get ids => ExerciseDemo.ids;

  /// The one-line movement cue of [variantId], if it has a demonstration.
  static String? cueOf(String variantId) => ExerciseDemo.cueOf(variantId);

  @override
  Widget build(BuildContext context) => ExerciseDemo(
    variantId: variantId,
    name: name,
    height: height,
    showCue: showCue,
    color: strengthColor,
    ink: fjInk,
    background: duo(0xFF181818, 0xFFF7F8FA),
    label: context.l10n.nameDemonstrationCue,
    cueStyle: TextStyle(fontSize: 12, color: muted, height: 1.3),
  );
}

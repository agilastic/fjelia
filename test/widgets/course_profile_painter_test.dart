import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:fjelia_core/services/course/course.dart';
import 'package:fjelia_core/services/course/course_profile.dart';
import 'package:fjelia_ui/course_profile_painter.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// The course profile the phone and the desktop share.
void main() {
  final course = Course(
    points: [
      for (var i = 0; i <= 400; i++)
        CoursePoint(47, 11 + i / 4000, 600 + 300 * math.sin(i / 40), i * 50.0),
    ],
  );
  final profile = analyseCourse(course)!;
  const checkpoints = [
    CourseCheckpoint(name: 'Aid 1', km: 6),
    CourseCheckpoint(name: 'Aid 2 with a long name', km: 6.5),
    CourseCheckpoint(name: 'Summit', km: 15),
  ];
  CourseProfilePainter painter({double? hover, List<CourseCheckpoint>? cps}) =>
      CourseProfilePainter(
        profile: profile,
        checkpoints: cps ?? checkpoints,
        hoverKm: hover,
        left: 38,
        bottom: 16,
        text: const TextStyle(color: Color(0xFF888888)),
        line: const Color(0xFF333333),
        labelSize: 9,
        rowHeight: 12,
        nameWidth: 90,
        dotRadius: 3.5,
      );

  void draw(CourseProfilePainter p, Size size) {
    final recorder = ui.PictureRecorder();
    p.paint(Canvas(recorder), size);
    recorder.endRecording().dispose();
  }

  test('draws in the phone\'s and the desktop\'s sizes, with and without '
      'checkpoints and the hover line', () {
    draw(painter(hover: 10), const Size(360, 200));
    draw(painter(cps: const []), const Size(900, 260));
    draw(painter(hover: 0), const Size(60, 40));
  });

  test('repaints only when something shown changed', () {
    final p = painter(hover: 3);
    expect(p.shouldRepaint(painter(hover: 3)), isFalse);
    expect(p.shouldRepaint(painter(hover: 4)), isTrue);
    expect(p.shouldRepaint(painter(hover: 3, cps: const [])), isTrue);
  });
}

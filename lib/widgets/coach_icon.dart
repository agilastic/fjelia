import 'package:flutter/material.dart';

/// A coach: head with a cap, shoulders, a lanyard and a whistle, in one
/// colour like an icon. Material has no such icon.
class CoachIcon extends StatelessWidget {
  const CoachIcon({super.key, required this.color, this.size = 24});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _CoachPainter(color)),
  );
}

class _CoachPainter extends CustomPainter {
  _CoachPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final fill = Paint()..color = color;
    final clear = Paint()..blendMode = BlendMode.clear;
    canvas.saveLayer(Offset.zero & size, Paint());
    // Head and cap: the crown over the head, the brim to the right.
    canvas.drawCircle(Offset(.46 * s, .33 * s), .15 * s, fill);
    canvas.drawArc(
      Rect.fromLTWH(.29 * s, .11 * s, .34 * s, .30 * s),
      3.14159,
      3.14159,
      true,
      fill,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(.42 * s, .22 * s, .38 * s, .06 * s),
        Radius.circular(.03 * s),
      ),
      fill,
    );
    // A gap between the cap and the face.
    canvas.drawRect(Rect.fromLTWH(.29 * s, .255 * s, .13 * s, .025 * s), clear);
    // Shoulders.
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(.12 * s, .54 * s, .70 * s, .46 * s),
        topLeft: Radius.circular(.22 * s),
        topRight: Radius.circular(.22 * s),
      ),
      fill,
    );
    // The lanyard and the whistle, cut out of the shirt.
    final lanyard = Paint()
      ..blendMode = BlendMode.clear
      ..style = PaintingStyle.stroke
      ..strokeWidth = .05 * s
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
      Path()
        ..moveTo(.33 * s, .58 * s)
        ..lineTo(.47 * s, .80 * s)
        ..lineTo(.61 * s, .58 * s),
      lanyard,
    );
    canvas.drawCircle(Offset(.47 * s, .87 * s), .075 * s, clear);
    canvas.drawCircle(Offset(.47 * s, .87 * s), .04 * s, fill);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_CoachPainter old) => old.color != color;
}

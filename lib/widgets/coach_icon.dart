import 'package:flutter/material.dart';

/// A coach: head with a cap, shoulders, a lanyard and a whistle, drawn in
/// outline on Material's 24-unit grid with its 2-unit line, so it sits with
/// the outlined icons around it. Material has no such icon.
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
    canvas.scale(size.width / 24);
    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = color;
    // Head.
    canvas.drawCircle(const Offset(11, 8.6), 3.8, line);
    // Cap: the crown over the head, the brim forward.
    canvas.drawPath(
      Path()
        ..moveTo(6.8, 7.2)
        ..arcToPoint(
          const Offset(15.2, 7.2),
          radius: const Radius.circular(4.3),
        )
        ..lineTo(20.5, 7.2),
      line,
    );
    canvas.drawLine(const Offset(6.8, 7.2), const Offset(15.2, 7.2), line);
    // Shoulders.
    canvas.drawPath(
      Path()
        ..moveTo(3, 22)
        ..lineTo(3, 20.2)
        ..arcToPoint(
          const Offset(9.4, 14.2),
          radius: const Radius.circular(6),
        )
        ..lineTo(12.6, 14.2)
        ..arcToPoint(
          const Offset(19, 20.2),
          radius: const Radius.circular(6),
        )
        ..lineTo(19, 22),
      line,
    );
    // Lanyard and whistle.
    final thin = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      Path()
        ..moveTo(8.7, 14.9)
        ..lineTo(11, 18.4)
        ..lineTo(13.3, 14.9),
      thin,
    );
    canvas.drawCircle(const Offset(11, 20), 1.8, fill);
  }

  @override
  bool shouldRepaint(_CoachPainter old) => old.color != color;
}

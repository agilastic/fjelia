import 'package:flutter/widgets.dart';

/// Small text read larger, large text as it is: 7 pt becomes 11 (Apple's
/// smallest text size), 10 about 12, 12 about 13, and from 14 on nothing
/// changes. The size the athlete chose for the phone (Dynamic Type) applies
/// on top. Without frames around the cards, small labels and notes had to
/// carry the structure alone (17 Dec 2026).
class ReadableTextScaler extends TextScaler {
  const ReadableTextScaler(this.base);

  /// The phone's own scaling, applied after.
  final TextScaler base;

  /// Smallest size text is shown at, before the phone's scaling.
  static const floor = 11.0;

  /// From this size on text is shown as written.
  static const from = 14.0;

  /// [fontSize] as shown before the phone's scaling: 7 → 11 rising evenly
  /// to 14 → 14.
  static double readable(double fontSize) {
    if (fontSize >= from) return fontSize;
    const lowest = 7.0;
    final t = ((fontSize - lowest) / (from - lowest)).clamp(0.0, 1.0);
    return floor + (from - floor) * t;
  }

  @override
  double scale(double fontSize) => base.scale(readable(fontSize));

  @override
  // ignore: deprecated_member_use
  double get textScaleFactor => base.textScaleFactor;

  @override
  bool operator ==(Object other) =>
      other is ReadableTextScaler && other.base == base;

  @override
  int get hashCode => Object.hash(ReadableTextScaler, base);
}

/// [child] with [ReadableTextScaler] over the phone's own text scaling.
class ReadableText extends StatelessWidget {
  const ReadableText({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    if (media.textScaler is ReadableTextScaler) return child;
    return MediaQuery(
      data: media.copyWith(textScaler: ReadableTextScaler(media.textScaler)),
      child: child,
    );
  }
}

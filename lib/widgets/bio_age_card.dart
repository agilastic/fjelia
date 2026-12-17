import '../theme/fjelia_style.dart';
import '../l10n/l10n_ext.dart';

import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../theme/readable_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/bio_age_provider.dart';
import 'package:fjelia_core/services/bio_age_activity.dart';
import 'package:fjelia_core/services/bio_age_service.dart';
import 'app_widgets.dart';

const _accent = [Color(0xFF9D7BFF), Color(0xFFFF7AD9)];
const _band = [Color(0xFF3EE0FF), Color(0xFF9D7BFF), Color(0xFFFF7AD9)];
const _helps = [mint, Color(0xFF3EE0FF)];
const _slows = [Color(0xFFFFB13D), Color(0xFFFF7A59)];

/// The biological age from all factors (with its ±4-year range and how it
/// moved in four weeks), the fitness age from VO₂max alone beside it, and
/// where life tends to lead: a band from population statistics; the factors
/// say which way they push.
class BioAgeCard extends ConsumerWidget {
  const BioAgeCard({super.key, this.expanded = false});
  final bool expanded;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(bioAgeProvider);
    // The detail view shows the content on the page itself, under the
    // sheet's title; Status shows it as a card.
    Widget framed(Widget child, {VoidCallback? onTap}) => expanded
        ? child
        : SectionCard(
            title: context.l10n.biologicalAge,
            accent: _accent,
            onTap: onTap,
            child: child,
          );
    return result.when(
      loading: () => framed(const LinearProgressIndicator()),
      error: (e, _) => DataError(e),
      data: (r) => framed(
        r == null
            ? EmptyState(context.l10n.addYourBirthYearIn)
            : _Body(
                r: r,
                change: ref.watch(bioAgeChangeProvider).valueOrNull,
                expanded: expanded,
              ),
        onTap: () => showAppSheet(
          context,
          SheetPage(
            title: context.l10n.biologicalAge,
            child: const SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: BioAgeCard(expanded: true),
            ),
          ),
        ),
      ),
    );
  }
}

class _Body extends StatefulWidget {
  const _Body({required this.r, required this.expanded, this.change});
  final BioAgeResult r;
  final bool expanded;

  /// How the age gap moved in four weeks, in years; null without data then.
  final double? change;

  @override
  State<_Body> createState() => _BodyState();
}

/// Everything comes in once: the ring fills while the fitness age counts,
/// the band glows up on the life line, the factors follow one by one.
class _BodyState extends State<_Body> with SingleTickerProviderStateMixin {
  late final _run = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_run.isDismissed) {
      if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
        _run.value = 1;
      } else {
        _run.forward();
      }
    }
  }

  @override
  void dispose() {
    _run.dispose();
    super.dispose();
  }

  Animation<double> _phase(double from, double to) => CurvedAnimation(
    parent: _run,
    curve: Interval(from, to, curve: Curves.easeOutCubic),
  );

  @override
  Widget build(BuildContext context) {
    final r = widget.r, l10n = context.l10n;
    // The biological age's gap to the calendar age, to a tenth of a year.
    final gap = r.deltaYears;
    final years = valueText(gap.abs(), 1);
    final change = widget.change;
    final younger = gap <= -.05, older = gap >= .05;
    final vo2Class = switch (r.vo2Class) {
      'Below Avg' => l10n.vo2ClassBelowAvg,
      'Average' => l10n.vo2ClassAverage,
      'Above Avg' => l10n.vo2ClassAboveAvg,
      'Good' => l10n.vo2ClassGood,
      'Excellent' => l10n.vo2ClassExcellent,
      'Elite' => l10n.vo2ClassElite,
      _ => r.vo2Class,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // As the other cards: the figure, and on the right how it compares
        // with the calendar age and how it moved in four weeks.
        HeroRow(
          value: r.bioAge <= 20 ? '≤ 20' : valueText(r.bioAge, 0),
          unit: l10n.ageYearsUnit,
          status: younger
              ? l10n.bioAgeYoungerShort(years)
              : older
              ? l10n.bioAgeOlderShort(years)
              : l10n.bioAgeSameAsAge,
          statusColor: younger
              ? mint
              : older
              ? _slows.first
              : muted,
          detail: change == null
              ? null
              : l10n.bioAgeChange4Weeks(
                  '${change > 0
                      ? '+'
                      : change < 0
                      ? '−'
                      : '±'}'
                  '${valueText(change.abs(), 1)}',
                ),
        ),
        const SizedBox(height: 14),
        Row(
          key: const ValueKey('bio-age-range'),
          children: [
            Expanded(child: StatPair(l10n.calendarAge, '${r.age.floor()}')),
            Expanded(
              child: StatPair(l10n.fitnessAge, valueText(r.fitnessAge, 0)),
            ),
            Expanded(
              child: StatPair(
                l10n.range,
                '${valueText(r.rangeLow, 0)}–${valueText(r.rangeHigh, 0)}',
              ),
            ),
          ],
        ),
        if (widget.expanded) ...[
          const SizedBox(height: 10),
          Text(
            'VO₂max ${valueText(r.vo2max, 1)} · $vo2Class',
            style: TextStyle(fontSize: 12, color: muted),
          ),
        ],
        if (!r.activity.isComplete || r.activity.usesStepEstimate)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 14, color: muted),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    r.activity.isComplete
                        ? l10n.bioAgeActivityEstimatedLabel
                        : l10n.bioAgeActivityUnknownLabel,
                    style: TextStyle(fontSize: 11, color: muted, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        if (widget.expanded) ...[
          const SizedBox(height: 18),
          _LifespanLine(r: r, glow: _phase(.3, 1)),
          const SizedBox(height: 18),
          _Factors(pushes: r.pushes, activity: r.activity, run: _run),
          const SizedBox(height: 14),
          _ActivityDetails(activity: r.activity),
          const SizedBox(height: 12),
          Text(
            l10n.bioAgeModelNote,
            style: TextStyle(color: muted, fontSize: 11, height: 1.4),
          ),
        ],
      ],
    );
  }
}

/// The life line from today on, with the lifespan as a glowing band, not a
/// point: the model cannot say a year, only where life tends to lead.
class _LifespanLine extends StatelessWidget {
  const _LifespanLine({required this.r, required this.glow});
  final BioAgeResult r;
  final Animation<double> glow;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final band = r.lifespanBand;
    final today = r.age.floor();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                l10n.lifespanBandTitle.toUpperCase(),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  color: muted,
                ),
              ),
            ),
            Text(
              l10n.lifespanBandYears(band.low, band.high),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 46,
          child: AnimatedBuilder(
            animation: glow,
            builder: (context, _) => CustomPaint(
              size: Size.infinite,
              painter: _LinePaint(
                today: today,
                low: band.low,
                high: band.high,
                t: glow.value,
                todayLabel: l10n.todayAge(today),
                // The app's font: a painter does not inherit it.
                labelStyle: DefaultTextStyle.of(context).style.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: fjInk70,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.lifespanBandNote,
          style: TextStyle(fontSize: 11, color: muted, height: 1.4),
        ),
      ],
    );
  }
}

class _LinePaint extends CustomPainter {
  _LinePaint({
    required this.today,
    required this.low,
    required this.high,
    required this.t,
    required this.todayLabel,
    required this.labelStyle,
  });
  final int today, low, high;
  final double t;
  final String todayLabel;
  final TextStyle labelStyle;

  @override
  void paint(Canvas c, Size s) {
    // From a little before today to past the band, so both have room.
    final from = math.max(0, today - 10).toDouble();
    final to = math.max(high + 8, 100).toDouble();
    double x(num age) => (age - from) / (to - from) * s.width;
    final y = s.height - 12;

    // The line: solid up to today, then fading into the future.
    c.drawLine(
      Offset(0, y),
      Offset(x(today), y),
      Paint()
        ..color = fjInk.withValues(alpha: .35)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
    c.drawLine(
      Offset(x(today), y),
      Offset(s.width, y),
      Paint()
        ..shader = LinearGradient(
          colors: [fjInk.withValues(alpha: .18), fjInk.withValues(alpha: .02)],
        ).createShader(Rect.fromLTWH(x(today), y - 1, s.width, 2))
        ..strokeWidth = 2,
    );

    // The band, plain: where the statistics place the lifespan.
    final mid = (x(low) + x(high)) / 2;
    final half = (x(high) - x(low)) / 2 * t;
    if (half > 0) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(mid - half, y - 5, mid + half, y + 5),
          const Radius.circular(5),
        ),
        Paint()..color = fjAccent(_band[1]).withValues(alpha: .55),
      );
    }

    // Today: a dot with its age above.
    final dot = Offset(x(today), y);
    c.drawCircle(dot, 4.5, Paint()..color = fjAccent(mint));
    final label = TextPainter(
      // Chart labels read as the rest of the text (theme/readable_text.dart).
      textScaler: const ReadableTextScaler(TextScaler.noScaling),
      text: TextSpan(text: todayLabel, style: labelStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    final lx = (dot.dx - label.width / 2).clamp(0.0, s.width - label.width);
    label.paint(c, Offset(lx, y - 30));
  }

  @override
  bool shouldRepaint(covariant _LinePaint old) =>
      old.t != t ||
      old.today != today ||
      old.low != low ||
      old.high != high ||
      old.labelStyle != labelStyle;
}

/// What helps and what slows, as chips that come in one by one; how much
/// only as one or two dots, never in years.
class _Factors extends StatelessWidget {
  const _Factors({
    required this.pushes,
    required this.activity,
    required this.run,
  });
  final List<({String factor, FactorPush push})> pushes;
  final BioAgeActivity activity;
  final Animation<double> run;

  String _name(BuildContext context, String key) {
    final l10n = context.l10n;
    return switch (key) {
      'vo2max' => 'VO₂max',
      'grip' => l10n.gripStrength,
      'resting_hr' => l10n.restingHr,
      'blood_pressure' => l10n.bioFactorBloodPressure,
      'visceral_fat' => l10n.bioFactorVisceralFat,
      'activity' => l10n.bioAgeActivity,
      'smoking' => l10n.smoking,
      'alcohol' => l10n.alcohol,
      'diabetes' => l10n.diabetes,
      'hba1c' => l10n.hba1c,
      'lipids' => l10n.bioFactorLipids,
      'apob' => l10n.apob,
      'inflammation' => l10n.bioFactorInflammation,
      'kidney_health' => l10n.bioFactorKidney,
      _ => key,
    };
  }

  @override
  Widget build(BuildContext context) {
    final helps = [
      for (final p in pushes)
        if (p.push == FactorPush.helps || p.push == FactorPush.helpsMuch) p,
    ];
    final slows = [
      for (final p in pushes)
        if (p.push == FactorPush.slows || p.push == FactorPush.slowsMuch) p,
    ];
    var i = 0;
    Widget group(
      String title,
      List<Color> colors,
      List<({String factor, FactorPush push})> items,
    ) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
            color: fjAccent(colors.first),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final p in items)
              _ChipIn(
                run: run,
                index: i++,
                child: _FactorChip(
                  name:
                      '${p.factor == 'activity' && activity.usesStepEstimate ? '≈ ' : ''}'
                      '${_name(context, p.factor)}',
                  strong:
                      p.push == FactorPush.helpsMuch ||
                      p.push == FactorPush.slowsMuch,
                  colors: colors,
                ),
              ),
          ],
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (helps.isNotEmpty) group(context.l10n.factorHelps, _helps, helps),
        if (helps.isNotEmpty && slows.isNotEmpty) const SizedBox(height: 14),
        if (slows.isNotEmpty) group(context.l10n.factorSlows, _slows, slows),
      ],
    );
  }
}

/// Moves and grows in after the ones before it (no opacity layer over the
/// chip's glow, which Impeller cannot pass down).
class _ChipIn extends StatelessWidget {
  const _ChipIn({required this.run, required this.index, required this.child});
  final Animation<double> run;
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final start = (.45 + index * .06).clamp(0.0, .9);
    final a = CurvedAnimation(
      parent: run,
      curve: Interval(
        start,
        math.min(1, start + .3),
        curve: Curves.easeOutBack,
      ),
    );
    return AnimatedBuilder(
      animation: a,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, (1 - a.value) * 10),
        child: Transform.scale(scale: .6 + .4 * a.value, child: child),
      ),
      child: child,
    );
  }
}

class _FactorChip extends StatelessWidget {
  const _FactorChip({
    required this.name,
    required this.strong,
    required this.colors,
  });
  final String name;
  final bool strong;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(12, 7, 10, 7),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: LinearGradient(
        colors: [for (final c in colors) c.withValues(alpha: .16)],
      ),
      border: Border.all(color: colors.first.withValues(alpha: .45)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Long names (French, Finnish, large text) wrap inside the chip.
        Flexible(
          child: Text(
            name,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: fjInk,
            ),
          ),
        ),
        const SizedBox(width: 6),
        for (var d = 0; d < (strong ? 2 : 1); d++)
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.only(left: 2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: fjAccent(colors.first),
              boxShadow: [
                BoxShadow(
                  color: colors.first.withValues(alpha: .6),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

class _ActivityDetails extends StatelessWidget {
  const _ActivityDetails({required this.activity});

  final BioAgeActivity activity;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: fjInk.withAlpha(8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: fjInk10),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(fontSize: 11, color: muted, height: 1.5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.bioAgeActivityBasis,
              style: TextStyle(color: fjInk70, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            if (activity.reportedDays > 0)
              Text(
                l10n.bioAgeActivityReported(
                  valueText(activity.reportedMinutes),
                ),
              ),
            if (activity.usesStepEstimate)
              Text(
                l10n.bioAgeActivitySteps(
                  valueText(activity.estimatedWalkingMinutes),
                ),
              ),
            Text(l10n.bioAgeActivityCoverage(activity.coveredDays)),
            if (activity.usesStepEstimate) ...[
              const SizedBox(height: 8),
              Text(l10n.bioAgeActivityEstimateNotice),
            ],
            if (!activity.isComplete) ...[
              const SizedBox(height: 8),
              Text(l10n.bioAgeActivityIncomplete),
            ],
          ],
        ),
      ),
    );
  }
}

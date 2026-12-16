import '../../theme/fjelia_style.dart';
import '../../l10n/formats.dart';
import '../../l10n/l10n_ext.dart';
import '../../providers/blood_pressure_insights_provider.dart';
import '../../providers/offline_bp_provider.dart';
import '../../providers/ownoop_bp_provider.dart';
import '../../providers/ownoop_provider.dart' show ownoopPairedProvider;
import '../../widgets/ownoop_calibration_card.dart';
import '../../services/offline_bp_readings.dart';

import 'package:fjelia_core/services/data_providers.dart';
import 'package:fjelia_core/services/hilo/offline_bp.dart'
    show OfflineBpEstimate;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/day_data_provider.dart';
import '../../widgets/app_widgets.dart';

import 'package:intl/intl.dart';

import 'bp_variation_chart.dart';

import 'package:fjelia_core/utils/week.dart';

import '../../providers/week_start_provider.dart';
import '../../models/bp_category.dart';
import '../../db/database.dart' show BpMeasurement;

import 'package:fjelia_service_api/fjelia_service_api.dart' show BpSegment;

class BpScreen extends ConsumerStatefulWidget {
  const BpScreen({super.key});
  @override
  ConsumerState<BpScreen> createState() => _BpState();
}

class _BpState extends ConsumerState<BpScreen> {
  BpPeriod period = BpPeriod.day;
  int offset = 0;
  @override
  Widget build(BuildContext context) {
    final selected = ref.watch(selectedDateProvider);
    final d = period == BpPeriod.month
        ? DateTime(selected.year, selected.month - offset)
        : DateTime(
            selected.year,
            selected.month,
            selected.day - offset * (period == BpPeriod.week ? 7 : 1),
          );
    final start = period == BpPeriod.month
        ? DateTime(d.year, d.month)
        : period == BpPeriod.week
        ? weekStartOf(d, mondayFirst: ref.watch(weekStartsOnMondayProvider))
        : d;
    final end = period == BpPeriod.month
        ? DateTime(start.year, start.month + 1)
        : DateTime(
            start.year,
            start.month,
            start.day + (period == BpPeriod.week ? 7 : 1),
          );
    final today = DateUtils.dateOnly(DateTime.now());
    final state = ref.watch(
      bloodPressureInsightsProvider((start: start, end: end, period: period)),
    );
    final offlineBp = ref.watch(offlineBpProvider).valueOrNull;
    final ownoopBp = ref.watch(ownoopBpProvider).valueOrNull;
    final unchecked =
        ref.watch(ownoopUncheckedBpProvider).valueOrNull?.estimates ??
        const <OfflineBpEstimate>[];
    List<BpPoint> inPeriod(List<OfflineBpEstimate> estimates) => [
      for (final e in estimates)
        if (!e.recording.start.toLocal().isBefore(start) &&
            e.recording.start.toLocal().isBefore(end))
          (
            at: e.recording.start,
            systolic: e.value.systolic,
            diastolic: e.value.diastolic,
          ),
    ];
    // Stored offline readings are the main series; the lime circles show
    // only the estimates not stored (before the first calibration).
    final storedOffline = {
      for (final b in state.valueOrNull?.buckets ?? const <BpVariationBucket>[])
        for (final r in b.readings)
          if (r.measurementType == bpOfflineType)
            r.measuredAt.millisecondsSinceEpoch ~/ 60000,
    };
    final offline = [
      for (final p in inPeriod(offlineBp?.estimatesV3 ?? const []))
        if (!storedOffline.contains(p.at.millisecondsSinceEpoch ~/ 60000)) p,
    ];
    // Cuff readings: the stored ones, and those only the research archive
    // keeps (calibrations), each once.
    final stored = state.valueOrNull?.cuff ?? const <BpPoint>[];
    final cuff = <BpPoint>[
      ...stored,
      for (final c
          in ref.watch(archiveCuffReadingsProvider).valueOrNull ?? const [])
        if (!c.at.toLocal().isBefore(start) &&
            c.at.toLocal().isBefore(end) &&
            !stored.any(
              (s) =>
                  s.at.difference(c.at).abs() < const Duration(minutes: 3) &&
                  s.systolic == c.systolic &&
                  s.diastolic == c.diastolic,
            ))
          (
            at: c.at,
            systolic: c.systolic.toDouble(),
            diastolic: c.diastolic.toDouble(),
          ),
    ];
    // The strap's series: its stored readings, and the drawn estimates not
    // stored yet, each minute once.
    final ownoopStored =
        ref
            .watch(ownoopStoredBpProvider((start: start, end: end)))
            .valueOrNull ??
        const <BpMeasurement>[];
    final ownoopMinutes = {
      for (final r in ownoopStored)
        r.measuredAt.millisecondsSinceEpoch ~/ 60000,
    };
    final ownoop = <BpPoint>[
      for (final r in ownoopStored)
        (
          at: r.measuredAt,
          systolic: r.systolic.toDouble(),
          diastolic: r.diastolic.toDouble(),
        ),
      for (final p in inPeriod(ownoopBp ?? const []))
        if (!ownoopMinutes.contains(p.at.millisecondsSinceEpoch ~/ 60000)) p,
      // Before its checks pass, the strap's estimate only when asked for:
      // research, named unchecked, never stored.
      ...inPeriod(unchecked),
    ];
    final bp = state.valueOrNull?.summary;
    final buckets = state.valueOrNull?.buckets ?? <BpVariationBucket>[];
    final periodLabel = period == BpPeriod.month
        ? DateFormat.yMMMM().format(start)
        : period == BpPeriod.week
        ? '${DateFormat.MMMd().format(start)} – ${DateFormat.MMMd().format(DateTime(end.year, end.month, end.day - 1))}'
        : DateUtils.isSameDay(d, today)
        ? context.l10n.today
        : dayText(d);
    final isToday = period == BpPeriod.day && DateUtils.isSameDay(d, today);
    // Today: the latest reading, with its time, source and pulse; any other
    // day, week or month: the average.
    BpMeasurement? latest;
    for (final b in buckets) {
      for (final r in b.readings) {
        if (latest == null || r.measuredAt.isAfter(latest.measuredAt)) {
          latest = r;
        }
      }
    }
    final current = isToday ? latest : null;
    final shown = current != null
        ? (
            systolic: current.systolic.toDouble(),
            diastolic: current.diastolic.toDouble(),
          )
        : bp == null
        ? null
        : (systolic: bp.avgSystolic, diastolic: bp.avgDiastolic);
    final source = current == null
        ? null
        : current.kind == 'derived'
        ? context.l10n.bpSourceOffline
        : providerName(
            current.source ?? bpSourceOfType(current.measurementType),
          );
    final caption = current != null
        ? [
            DateFormat.Hm().format(current.measuredAt.toLocal()),
            ?source,
            if (current.heartRate > 0) context.l10n.bpPulse(current.heartRate),
          ].join(' · ')
        : period == BpPeriod.week
        ? context.l10n.weeklyAvg
        : period == BpPeriod.month
        ? context.l10n.monthlyAvg
        : isToday
        ? context.l10n.bpTodaysReading
        : dayText(d);
    // The night's average, 22 to 6 h, from the summary's hours.
    final nights = [
      for (final s in bp?.segments ?? const <BpSegment>[])
        if (s.dayNightTag == 'NIGHT' &&
            s.systolic != null &&
            s.diastolic != null)
          s,
    ];
    final night = nights.isEmpty
        ? null
        : (
            systolic:
                (nights.fold<double>(0, (a, s) => a + s.systolic!) /
                        nights.length)
                    .round(),
            diastolic:
                (nights.fold<double>(0, (a, s) => a + s.diastolic!) /
                        nights.length)
                    .round(),
          );
    final lastCuff = cuff.isEmpty
        ? null
        : cuff.reduce((a, b) => b.at.isAfter(a.at) ? b : a);
    return SheetPage(
      title: context.l10n.bloodPressureInsights,
      showBack: false,
      titleSize: 12,
      backgroundColor: panel,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _BpHeader(
            value: shown,
            caption: caption,
            category: shown == null
                ? null
                : bpCategory(shown.systolic, shown.diastolic),
          ),
          const SizedBox(height: 10),
          // The three figures as tall as the tallest.
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _BpTile(
                    label: isToday
                        ? context.l10n.today
                        : context.l10n.bpTileRange,
                    value: bp == null
                        ? '—'
                        : '${bp.minSystolic}–${bp.maxSystolic}',
                    detail: bp == null
                        ? ''
                        : '${bp.minDiastolic}–${bp.maxDiastolic} mmHg',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _BpTile(
                    label: context.l10n.bpTileNight,
                    value: night == null
                        ? '—'
                        : '${night.systolic}/${night.diastolic}',
                    detail: bp?.nightDippingPercent == null
                        ? ''
                        : context.l10n.bpNightDippingPercent(
                            bp!.nightDippingPercent!.fixed(1),
                          ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _BpTile(
                    label: context.l10n.bpCuffLegend,
                    value: lastCuff == null
                        ? '—'
                        : '${lastCuff.systolic.round()}/${lastCuff.diastolic.round()}',
                    detail: lastCuff == null
                        ? ''
                        : period == BpPeriod.day
                        ? DateFormat.Hm().format(lastCuff.at.toLocal())
                        : DateFormat.MMMd().format(lastCuff.at.toLocal()),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SectionCard(
            child: Column(
              children: [
                // Day, week or month, and which one, in one row; it wraps
                // on a narrow phone.
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runSpacing: 4,
                  children: [
                    Wrap(
                      spacing: 4,
                      children: [
                        for (final p in BpPeriod.values)
                          ChoiceChip(
                            visualDensity: VisualDensity.compact,
                            label: Text(switch (p) {
                              BpPeriod.day => context.l10n.bpPeriodDay,
                              BpPeriod.week => context.l10n.week,
                              BpPeriod.month => context.l10n.month,
                            }),
                            selected: period == p,
                            onSelected: (_) => setState(() {
                              period = p;
                              offset = 0;
                            }),
                          ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          tooltip: context.l10n.previousBloodPressurePeriod,
                          onPressed: () => setState(() => offset++),
                          icon: const Icon(Icons.chevron_left),
                        ),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 150),
                          child: Text(
                            periodLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12, color: fjInk70),
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          tooltip: context.l10n.nextBloodPressurePeriod,
                          onPressed: offset == 0
                              ? null
                              : () => setState(() => offset--),
                          icon: const Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                if (state.isLoading && !state.hasValue)
                  const SizedBox(
                    height: 366,
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state.hasError && !state.hasValue)
                  DataError(state.error!)
                else
                  BpVariationChart(
                    buckets: buckets,
                    period: period,
                    offline: offline,
                    reference: state.valueOrNull?.reference ?? const [],
                    cuff: cuff,
                    ownoop: ownoop,
                    ownoopUnchecked: unchecked.isNotEmpty,
                  ),
              ],
            ),
          ),
          // Measuring (now, or 24 h) is in the + menu, not here.
          // A paired strap whose estimate is not drawn says why.
          if (ref.watch(ownoopPairedProvider).valueOrNull != null &&
              ref.watch(ownoopBpProgressProvider).valueOrNull?.done != true)
            const OwnoopCalibrationCard(),
        ],
      ),
    );
  }
}

/// The value of the moment, large, with what it was and its ESH category: a
/// chip, and a thin bar from optimal to high with a mark at the systolic.
class _BpHeader extends StatelessWidget {
  const _BpHeader({
    required this.value,
    required this.caption,
    required this.category,
  });
  final ({double systolic, double diastolic})? value;
  final String caption;
  final BpCategory? category;

  @override
  Widget build(BuildContext context) {
    final v = value, c = category;
    return Container(
      key: const ValueKey('bp-header'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: fjInk.withValues(alpha: .06),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // The value gives way on a narrow phone, the chip keeps its size.
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        v == null
                            ? '—/—'
                            : '${v.systolic.round()}/${v.diastolic.round()}',
                        key: const ValueKey('bp-header-value'),
                        style: const TextStyle(
                          color: Color(0xFFD3E96D),
                          fontSize: 40,
                          fontWeight: FontWeight.w800,
                          height: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 4, bottom: 4),
                        child: Text(
                          'mmHg',
                          style: TextStyle(fontSize: 12, color: muted),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (c != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: bpCategoryColor(c),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    bpCategoryLabel(c),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF10231B),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            v == null ? context.l10n.noMeasurements : caption,
            key: const ValueKey('bp-header-caption'),
            style: TextStyle(fontSize: 12, color: muted),
          ),
          if (v != null) ...[
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, box) {
                // The systolic from 90 to 180 mmHg along the bar.
                final at = ((v.systolic - 90) / 90).clamp(0.0, 1.0);
                return SizedBox(
                  height: 16,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        height: 7,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF50C3A7),
                              Color(0xFFA8CE58),
                              Color(0xFFFFD15C),
                              Color(0xFFF46D75),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: (box.maxWidth - 3) * at,
                        child: Container(
                          width: 3,
                          height: 16,
                          decoration: BoxDecoration(
                            color: fjInk,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            if (c == BpCategory.low)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  context.l10n.bpLowHint,
                  style: TextStyle(fontSize: 11, color: muted),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

/// One of the three small figures under the header.
class _BpTile extends StatelessWidget {
  const _BpTile({
    required this.label,
    required this.value,
    required this.detail,
  });
  final String label, value, detail;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: fjInk.withValues(alpha: .06),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 9, letterSpacing: .8, color: muted),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        if (detail.isNotEmpty)
          Text(detail, style: TextStyle(fontSize: 10.5, color: muted)),
      ],
    ),
  );
}

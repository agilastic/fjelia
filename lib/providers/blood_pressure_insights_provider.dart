import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fjelia_service_api/fjelia_service_api.dart';

import '../services/blood_pressure_chart_data.dart';
import '../services/offline_bp_readings.dart';
import 'database_provider.dart';
import 'day_data_provider.dart';

final bloodPressureInsightsProvider =
    FutureProvider.family<
      ({
        DailyBpSummary? summary,
        List<BpVariationBucket> buckets,
        List<BpPoint> reference,
        List<BpPoint> cuff,
      }),
      ({DateTime start, DateTime end, BpPeriod period})
    >((ref, request) async {
      if (request.period == BpPeriod.day)
        ref.watch(bpSummaryForDateProvider(request.start));
      final rows = request.period == BpPeriod.day
          ? await ref.watch(bpForDateProvider(request.start).future)
          : await ref.watch(
              bpPeriodReadingsProvider((
                start: request.start,
                end: request.end,
              )).future,
            );
      // Cuff readings are their own series; the buckets hold the main
      // series (offline where there is any), Hilo's readings then the
      // reference.
      final split = splitBpCuff(rows);
      final buckets = bpVariationBuckets(
        split.bracelet,
        request.start,
        request.end,
        request.period,
      );
      if (request.period == BpPeriod.day) {
        final workouts = await ref
            .watch(databaseProvider)
            .getActivitiesForDate(request.start);
        markBpDayBuckets(
          buckets,
          [
            for (final a in workouts)
              (
                start: a.startDate.toLocal(),
                duration: Duration(seconds: a.durationSeconds),
              ),
          ],
          DateTime.now(),
          reference: split.reference,
        );
      }
      return (
        summary: buildBpSummaryFromRecords(request.start, [
          for (final r in rows)
            if (!bpDerivedSeriesTypes.contains(r.measurementType) &&
                (split.reference.isEmpty ||
                    r.measurementType == bpOfflineType ||
                    bpCuffTypes.contains(r.measurementType)))
              r,
        ]),
        buckets: buckets,
        reference: split.reference,
        cuff: split.cuff,
      );
    });

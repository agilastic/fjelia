/// A data source's name as people know it, for a value's source line.
/// Unknown sources are shown as stored.
String dataSourceName(String source) {
  final normalized = source.toLowerCase();
  if (normalized == 'fjelia_ecg') return 'Polar H10';
  if (normalized.contains('garmin')) return 'Garmin';
  if (normalized.contains('coros')) return 'COROS';
  if (normalized.contains('polar')) return 'Polar';
  if (normalized.contains('suunto')) return 'Suunto';
  if (const {'whoop', 'ownoop', 'noop'}.contains(normalized)) return 'Ownoop';
  if (normalized.contains('aktiia') || normalized.contains('hilo')) {
    return 'Hilo / Aktiia';
  }
  if (normalized.contains('health')) return 'Apple Health';
  return source;
}

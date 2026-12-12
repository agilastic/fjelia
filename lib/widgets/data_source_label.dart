import 'package:fjelia_core/services/data_providers.dart';

/// A data source's name as people know it, for a value's source line.
/// Unknown sources are shown as stored. The names live in one list,
/// `dataProviders`, so a device is called the same everywhere.
String dataSourceName(String source) => providerName(source);

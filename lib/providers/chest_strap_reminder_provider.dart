import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/chest_strap_reminder_service.dart';
import 'database_provider.dart';
import 'hrv_reminder_provider.dart';

final chestStrapReminderProvider = Provider(
  (ref) => ChestStrapReminderService(
    ref.watch(databaseProvider),
    ref.watch(localNotificationGatewayProvider),
  ),
);

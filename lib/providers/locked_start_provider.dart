import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ai_coach_provider.dart' show aiCoachSettingsProvider;
import 'indoor_recording_provider.dart'
    show indoorHeartRatePairedProvider, indoorPairedProvider;
import 'source_priority_provider.dart' show sourcePriorityProvider;
import 'user_profile_provider.dart' show userProfileProvider;

/// Reads again what the keychain refused: iOS may start Fjelia in the
/// background with the phone locked, and a setting that failed then stayed
/// failed until the app was restarted. Called when the app comes to the
/// front; what was read is left alone.
final rereadAfterLockProvider = Provider<void Function()>(
  (ref) => () {
    void again<T>(ProviderBase<AsyncValue<T>> provider) {
      if (ref.exists(provider) && ref.read(provider).hasError) {
        ref.invalidate(provider);
      }
    }

    again(userProfileProvider);
    again(aiCoachSettingsProvider);
    again(sourcePriorityProvider);
    again(indoorPairedProvider);
    again(indoorHeartRatePairedProvider);
  },
);

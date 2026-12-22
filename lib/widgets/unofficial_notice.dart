import 'package:flutter/material.dart';

import '../l10n/l10n_ext.dart';
import '../services/unofficial_notice_store.dart';

/// How an unofficial connection reaches its service.
enum UnofficialAccess {
  /// With the athlete's account, the way the maker's own app does.
  account,

  /// Straight from the device over Bluetooth, without the maker's app.
  bluetooth,
}

/// An unofficial connection: the key its confirmation is kept under, the
/// name shown and how it connects.
class UnofficialService {
  const UnofficialService(this.key, this.name, this.access);
  final String key, name;
  final UnofficialAccess access;

  static const garmin = UnofficialService(
    'garmin',
    'Garmin Connect',
    UnofficialAccess.account,
  );
  static const suunto = UnofficialService(
    'suunto',
    'Suunto',
    UnofficialAccess.account,
  );
  static const coros = UnofficialService(
    'coros',
    'COROS',
    UnofficialAccess.account,
  );
  static const myWhoosh = UnofficialService(
    'mywhoosh',
    'MyWhoosh',
    UnofficialAccess.account,
  );
  static const renpho = UnofficialService(
    'renpho',
    'Renpho',
    UnofficialAccess.account,
  );
  static const polarFlow = UnofficialService(
    'polar_flow',
    'Polar Flow',
    UnofficialAccess.account,
  );
  static const matrix = UnofficialService(
    'matrix',
    'Matrix xID',
    UnofficialAccess.account,
  );
  static const aktiia = UnofficialService(
    'aktiia',
    'Aktiia',
    UnofficialAccess.account,
  );
  static const renphoScale = UnofficialService(
    'renpho_ble',
    'Renpho',
    UnofficialAccess.bluetooth,
  );
  static const hilo = UnofficialService(
    'hilo',
    'Hilo',
    UnofficialAccess.bluetooth,
  );
  static const whoop = UnofficialService(
    'whoop',
    'WHOOP',
    UnofficialAccess.bluetooth,
  );
}

/// Whether the athlete goes ahead with [service]: asked once, before its
/// first sign-in or pairing, that the connection is unofficial, may stop
/// working, may conflict with the service's terms and is for their own
/// account or device only. True at once when confirmed before.
Future<bool> confirmUnofficial(
  BuildContext context,
  UnofficialService service, {
  UnofficialNoticeStore store = const UnofficialNoticeStore(),
}) async {
  if (await store.confirmed(service.key)) return true;
  if (!context.mounted) return false;
  final l = context.l10n;
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      key: const ValueKey('unofficial-notice'),
      title: Text(l.unofficialTitle),
      content: Text(
        service.access == UnofficialAccess.account
            ? l.unofficialAccountBody(service.name)
            : l.unofficialBluetoothBody(service.name),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(l.cancel),
        ),
        FilledButton(
          key: const ValueKey('unofficial-accept'),
          onPressed: () => Navigator.pop(c, true),
          child: Text(l.unofficialAccept),
        ),
      ],
    ),
  );
  if (ok != true) return false;
  await store.confirm(service.key);
  return true;
}

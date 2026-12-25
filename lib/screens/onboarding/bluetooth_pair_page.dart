import 'package:flutter/material.dart';

import '../../widgets/info_panel.dart';
import '../../widgets/unofficial_notice.dart';

import '../../l10n/l10n_ext.dart';
import '../../theme/fjelia_style.dart';
import 'onboarding_widgets.dart';

/// Nothing of the kind was in reach.
class NothingFound implements Exception {
  const NothingFound();
}

/// Scans and pairs (with a choice when several are in reach): the paired
/// device's name, or null when none was chosen or the choice said so itself.
/// Throws [NothingFound] when nothing was in reach.
typedef BluetoothPair = Future<String?> Function(BuildContext context);

/// Pairing a Bluetooth device (chest strap, scale, wristband): its header,
/// the paired device ([pairedName], or the screen's own [pairedCard]) with
/// Forget when given, the scan button, a hint how to make it visible, what
/// the device adds once paired ([extra]), and Continue. The same for every
/// device.
class BluetoothPairPage extends StatefulWidget {
  const BluetoothPairPage({
    super.key,
    required this.accent,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.info,
    required this.scanLabel,
    required this.notFound,
    required this.pair,
    required this.pairedName,
    this.pairedCard,
    this.onForget,
    this.extra = const [],
    this.unofficial,
  });

  final Color accent;
  final IconData icon;
  final String title, subtitle, info, scanLabel;

  /// What to do when nothing was found (wear it, step on it …).
  final String notFound;
  final BluetoothPair pair;

  /// The paired device's name; null while none is paired.
  final String? pairedName;
  final Widget? pairedCard;
  final Future<void> Function()? onForget;
  final List<Widget> extra;

  /// An unofficial connection: asked once before its first pairing.
  final UnofficialService? unofficial;

  @override
  State<BluetoothPairPage> createState() => _BluetoothPairPageState();
}

class _BluetoothPairPageState extends State<BluetoothPairPage> {
  bool _scanning = false;
  String? _error;

  Future<void> _scan() async {
    if (widget.unofficial case final service?
        when !await confirmUnofficial(context, service)) {
      return;
    }
    if (!mounted) return;
    setState(() {
      _scanning = true;
      _error = null;
    });
    try {
      final name = await widget.pair(context);
      if (!mounted) return;
      setState(() => _scanning = false);
      if (name != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(InfoPanel(content: Text(context.l10n.namePaired(name))));
      }
    } on NothingFound {
      if (mounted) {
        setState(() {
          _scanning = false;
          _error = widget.notFound;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _scanning = false;
          _error = context.l10n.scanFailedE(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final accent = widget.accent;
    final paired = widget.pairedName != null;
    return Scaffold(
      backgroundColor: duo(0xFF111111, 0xFFF2F4F7),
      appBar: AppBar(leading: BackButton(color: duo(0xFFCCCCCC, 0xFF374151))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              OnboardingDeviceHeader(
                icon: widget.icon,
                color: accent,
                title: widget.title,
                subtitle: widget.subtitle,
              ),
              const SizedBox(height: 36),
              if (paired) ...[
                widget.pairedCard ??
                    Container(
                      key: const ValueKey('ble-paired'),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: accent.withAlpha(25),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: accent.withAlpha(90)),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            color: accent,
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              widget.pairedName!,
                              style: TextStyle(
                                color: fjInk,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (widget.onForget case final forget?)
                            TextButton(
                              key: const ValueKey('ble-forget'),
                              onPressed: forget,
                              child: Text(
                                l.forget,
                                style: const TextStyle(color: Colors.redAccent),
                              ),
                            ),
                        ],
                      ),
                    ),
                const SizedBox(height: 24),
              ],
              if (_error != null) ...[
                OnboardingErrorBanner(_error!),
                const SizedBox(height: 16),
              ],
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  key: const ValueKey('ble-scan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: fjInk,
                    disabledBackgroundColor: duo(0xFF2A2A2A, 0xFFEEF1F5),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _scanning ? null : _scan,
                  icon: _scanning
                      ? SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: fjInk,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.bluetooth_searching_rounded, size: 20),
                  label: Text(
                    _scanning
                        ? l.scanning
                        : paired
                        ? l.scanAgain
                        : widget.scanLabel,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              OnboardingInfoBox(widget.info),
              if (paired) ...[
                if (widget.extra.isNotEmpty) const SizedBox(height: 24),
                ...widget.extra,
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    key: const ValueKey('ble-continue'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00D4A0),
                      foregroundColor: Colors.black,
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(l.continueLabel),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward_rounded, size: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Lets the person choose one of [found] (by name and signal) when more
/// than one is in reach; the only one otherwise. Null when none was chosen.
Future<T?> chooseFound<T>(
  BuildContext context,
  List<T> found, {
  required String title,
  required String Function(T) name,
  required int Function(T) rssi,
}) async {
  if (found.length == 1) return found.first;
  return showDialog<T>(
    context: context,
    builder: (c) => SimpleDialog(
      title: Text(title),
      children: [
        for (final d in found)
          SimpleDialogOption(
            onPressed: () => Navigator.pop(c, d),
            child: Text(context.l10n.nameRssiDbm(name(d), rssi(d))),
          ),
      ],
    ),
  );
}

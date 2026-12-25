import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/l10n_ext.dart';
import '../../theme/fjelia_style.dart';
import '../../providers/live_tracking_provider.dart';
import '../../services/location_service.dart';
import '../../widgets/app_widgets.dart';
import '../../widgets/info_panel.dart';
import '../../widgets/live_publish.dart';

/// Settings → Live Tracking Profile: how the athlete appears on
/// races.fjelia.com and what is never shown. No account: the profile on the
/// server is made with the first publication.
class LiveTrackingPage extends ConsumerStatefulWidget {
  const LiveTrackingPage({super.key});
  @override
  ConsumerState<LiveTrackingPage> createState() => _LiveTrackingPageState();
}

class _LiveTrackingPageState extends ConsumerState<LiveTrackingPage> {
  static const _colors = [
    '#2563eb',
    '#dc2626',
    '#16a34a',
    '#9333ea',
    '#ea580c',
    '#0891b2',
    '#c026d3',
    '#65a30d',
  ];
  TextEditingController? _name;

  @override
  void dispose() {
    _name?.dispose();
    super.dispose();
  }

  LiveSettingsNotifier get _notifier => ref.read(liveSettingsProvider.notifier);
  Future<void> _save(LiveTrackingSettings s) =>
      runUiAction(context, () => _notifier.save(s));

  Future<void> _pickAvatar() async {
    // The picture goes to the server: the same consent as a publication.
    if (!await ensureLiveConsent(context, ref)) return;
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 85,
      requestFullMetadata: false,
    );
    if (picked == null) return;
    await _notifier.setAvatar(await picked.readAsBytes());
  }

  Future<void> _addZoneHere(LiveTrackingSettings s) async {
    final unavailable = context.l10n.liveNoLocation;
    final here = await LocationService().getCurrentLocation();
    if (here == null) throw StateError(unavailable);
    await _notifier.save(
      s.copyWith(
        zones: [
          ...s.zones,
          PrivacyZone(lat: here.latitude, lng: here.longitude),
        ],
      ),
    );
  }

  Color _color(String hex) =>
      Color(int.parse(hex.substring(1), radix: 16) | 0xFF000000);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = ref.watch(liveSettingsProvider).valueOrNull;
    if (s == null) {
      return SheetPage(
        title: l.liveProfileTitle,
        child: const Center(child: CircularProgressIndicator()),
      );
    }
    final name = _name ??= TextEditingController(text: s.displayName);
    final initials = s.displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0].toUpperCase())
        .join();
    TextStyle small() => TextStyle(fontSize: 12, color: muted, height: 1.4);
    return SheetPage(
      title: l.liveProfileTitle,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: s.color == null
                          ? mint
                          : _color(s.color!),
                      child: CircleAvatar(
                        radius: 27,
                        backgroundColor: const Color(0xFF1E2B40),
                        foregroundImage: s.avatarUrl == null
                            ? null
                            : NetworkImage(s.avatarUrl!),
                        child: Text(
                          initials.isEmpty ? '?' : initials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: TextField(
                        key: const ValueKey('live-display-name'),
                        controller: name,
                        maxLength: 40,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: l.liveDisplayName,
                        ),
                        onSubmitted: (v) => _save(s.copyWith(displayName: v)),
                        onTapOutside: (_) {
                          FocusScope.of(context).unfocus();
                          if (name.text != s.displayName) {
                            _save(s.copyWith(displayName: name.text));
                          }
                        },
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    TextButton.icon(
                      icon: const Icon(Icons.photo_outlined),
                      label: Text(l.liveAvatarChoose),
                      onPressed: s.displayName.trim().isEmpty
                          ? null
                          : () => runUiAction(context, _pickAvatar),
                    ),
                    if (s.avatarUrl != null)
                      TextButton(
                        onPressed: () =>
                            runUiAction(context, _notifier.removeAvatar),
                        child: Text(l.liveAvatarRemove),
                      ),
                  ],
                ),
                Text(l.liveAvatarHelp, style: small()),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionLabel(l.liveTrackColor),
          SectionCard(
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ChoiceChip(
                  label: Text(l.liveColorAuto),
                  selected: s.color == null,
                  onSelected: (_) => _save(s.copyWith(clearColor: true)),
                ),
                for (final c in _colors)
                  GestureDetector(
                    onTap: () => _save(s.copyWith(color: c)),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: _color(c),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: s.color == c ? fjInk : Colors.transparent,
                          width: 3,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionLabel(l.liveDefaults),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l.liveDefaultOn),
                  subtitle: Text(l.liveDefaultOnHelp, style: small()),
                  value: s.publishByDefault,
                  onChanged: (v) => _save(s.copyWith(publishByDefault: v)),
                ),
                const SizedBox(height: 6),
                Text(l.liveDefaultVisibility),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<LiveVisibility>(
                    showSelectedIcon: false,
                    segments: [
                      for (final v in LiveVisibility.values)
                        ButtonSegment(
                          value: v,
                          label: Text(liveVisibilityLabel(context, v)),
                        ),
                    ],
                    selected: {s.visibility},
                    onSelectionChanged: (v) =>
                        _save(s.copyWith(visibility: v.first)),
                  ),
                ),
                const SizedBox(height: 4),
                Text(liveVisibilityHelp(context, s.visibility), style: small()),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionLabel(l.livePrivacy),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Choice<int>(
                  title: l.liveHideEnds,
                  value: s.hideEndsM,
                  choices: LiveTrackingSettings.hideEndsChoices,
                  label: (m) => m == 0 ? l.liveHideEndsOff : l.liveMetres(m),
                  onChanged: (m) => _save(s.copyWith(hideEndsM: m)),
                ),
                _Choice<int>(
                  title: l.liveRetention,
                  value: s.retainDays,
                  choices: LiveTrackingSettings.retainChoices,
                  label: (d) =>
                      d == 0 ? l.liveRetainForever : l.liveRetainDays(d),
                  onChanged: (d) => _save(s.copyWith(retainDays: d)),
                ),
                const Divider(),
                Text(l.liveZones),
                Text(l.liveZonesHelp, style: small()),
                for (final (i, z) in s.zones.indexed)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.shield_outlined),
                    title: Text(
                      l.liveZoneRadius(
                        z.radiusM.round(),
                        z.label ??
                            '${z.lat.toStringAsFixed(3)}, ${z.lng.toStringAsFixed(3)}',
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () =>
                          _save(s.copyWith(zones: [...s.zones]..removeAt(i))),
                    ),
                  ),
                TextButton.icon(
                  key: const ValueKey('live-zone-add'),
                  icon: const Icon(Icons.add_location_alt_outlined),
                  label: Text(l.liveZoneAddHere),
                  onPressed: () => runUiAction(context, () => _addZoneHere(s)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (s.hasProfile)
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton.icon(
                    icon: const Icon(Icons.public),
                    label: Text(l.liveOpenList),
                    onPressed: () => launchUrl(
                      ref.read(liveApiProvider).liveRaces,
                      mode: LaunchMode.externalApplication,
                    ),
                  ),
                  TextButton.icon(
                    key: const ValueKey('live-delete-all'),
                    icon: const Icon(Icons.delete_forever_outlined),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                    ),
                    label: Text(l.liveDeleteAll),
                    onPressed: () => runUiAction(context, () async {
                      if (!await confirmAction(
                        context,
                        l.liveDeleteAll,
                        l.liveDeleteAllConfirm,
                      )) {
                        return;
                      }
                      await _notifier.deleteServerData();
                      if (context.mounted) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(InfoPanel(content: Text(l.liveDeleted)));
                      }
                    }),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          Text(l.liveProfileNote, style: small()),
        ],
      ),
    );
  }
}

class _Choice<T> extends StatelessWidget {
  const _Choice({
    required this.title,
    required this.value,
    required this.choices,
    required this.label,
    required this.onChanged,
  });
  final String title;
  final T value;
  final List<T> choices;
  final String Function(T) label;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(title),
    trailing: DropdownButton<T>(
      value: value,
      underline: const SizedBox.shrink(),
      items: [
        for (final c in choices)
          DropdownMenuItem(value: c, child: Text(label(c))),
      ],
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    ),
  );
}

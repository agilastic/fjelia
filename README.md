# Fjelia

Fjelia is a personal training and health app for endurance athletes, written in
Flutter. It combines data from your watch, scale and health sources in one place
and turns it into recovery, sleep, load and training-plan guidance — with an AI
coach that prefers **on-device Apple Intelligence** and offers Free AI when
it is unavailable.

> Fjelia is **not a medical device** and does not provide medical advice. See
> [Disclaimer](#disclaimer).

Website: <https://agilastic.github.io/fjelia/> (source in [`docs/`](docs/); served by GitHub Pages).

## Features

- **Health overview** — recovery, sleep (with stages), strain, energy, HRV,
  resting heart rate, blood pressure, weight and body composition.
- **ECG recordings** — Polar H10 live waveforms, local history, CSV import/export
  and PDF reports. **Indoor Training** records Bluetooth FTMS equipment and
  planned intervals into activity history, with FIT export. Open **+ → Indoor
  Training** in the app for supported equipment and recording options.
- **Training load** — load per week and day, zone polarization, fitness and
  fatigue, race predictions.
- **Aerobic threshold (DFA α1)** — from the beat-to-beat data of a chest strap
  in a workout's FIT file (Garmin with "Log HRV" on, Polar watches with a
  paired strap, or an imported file): heart rate, power or pace where α1
  crosses 0.75 (HRVT1) and 0.5 (HRVT2).
- **Thresholds from every source** — LT1, LT2 (running and cycling) and FTP
  from the app's tests, Garmin, COROS, DFA α1, the Polar profile and formulas,
  side by side. Fjelia proposes the best one; nothing changes until you apply
  it.
- **Training plan** — periodised plans towards a race goal, calibrated on your
  own history (volume, long sessions, intensity) and adapted to daily readiness;
  workouts can be pushed to Garmin.
- **AI coach** — chat and daily briefings. Default: Apple Intelligence
  when available, otherwise Free AI without a personal API key. Free AI is
  also selectable on supported Apple devices. Optional: local Qwen3.5 2B or 4B
  on compatible iPhones (1749 / 3061 MB download), or OpenAI, Anthropic, Gemini,
  Mistral or DeepSeek with your own API key.
  The local 4B option is available on iPhone 18 and newer.
- **Heat acclimation** with weather data, home-screen widgets, backup and export.
- **Data sources** — Garmin Connect, Polar, Suunto, COROS, MyWhoosh, Apple Health, Renpho
  scales, Hilo blood-pressure pods and WHOOP bands (Bluetooth). FIT, GPX and TCX
  files (also zipped) can be imported from any device or app, in Settings →
  System or by sharing them to Fjelia.

## Privacy

Health data is stored locally on the device (SQLite) and personal credentials
in the system keychain. Data is shared with the services you connect (for
example Garmin Connect). Cloud AI, including Free AI through
`ai.fjelia.com`, receives your messages and a health/training summary
after your explicit confirmation. Chat asks before each message or session;
Free AI briefings are generated on request after confirmation. Apple Intelligence
and downloaded Qwen models run on the device.
Free AI also sends a random installation ID for usage and spend attribution.
It contains no account or hardware identifiers and is excluded from Fjelia
backup export and restore. Apple platforms keep it in non-synchronizing,
device-only Keychain storage.

## Requirements

- Flutter 3.47.0 or newer (Dart 3.13+), Xcode for iOS/macOS builds.
- iOS 17 or later is the primary target; macOS builds too. Apple Intelligence
  needs a supported device with iOS/macOS 26 or later. Local Qwen uses MLX on
  compatible iPhones with A14 or newer; see the device requirements in the app.

## Build and run

```bash
flutter pub get
bash scripts/ensure-metal-toolchain.sh            # before iOS builds
python3 scripts/trust-mlx-plugin.py              # once per Mac, before iOS builds
flutter run --dart-define-from-file=secrets.json   # see "Build-time credentials"
flutter test
```

Helper scripts are in [`scripts/`](scripts/README.md). Optional per-developer
settings (device, signing team) go in `scripts/local.env` (git-ignored).

## Build-time credentials

Some services identify the *app* with credentials that must not live in a public
repository. They are supplied at build time and never stored in the source:

```bash
cp secrets.example.json secrets.json   # git-ignored; fill in what you have
flutter run --dart-define-from-file=secrets.json
```

| Key | Used for |
| --- | --- |
| `POLAR_CLIENT_ID` | Fjelia's Polar AccessLink client. Its secret never ships in the app: `push.fjelia.com` exchanges the sign-in code and refresh tokens. |
| `RENPHO_AES_KEY` | Renpho cloud |
| `PIRATE_WEATHER_KEY`, `WEATHER_API_KEY` | optional extra weather providers |

A service whose credentials are missing is simply unavailable in that build;
everything else works. Personal integrations use the user's **own** account.
Free AI is provided by the private service package and needs no user account
or API key; it asks before health context leaves the device.

## Optional service package

Some integrations are not part of this repository. The app depends on the
package `fjelia_service`; this repository contains only a stub of it
(`packages/fjelia_service`), whose features report that they are unavailable.
The interfaces live in the package `fjelia_service_api` of
[fjelia-core](https://github.com/agilastic/fjelia-core), the shared core this
app builds on. A build that has a real
implementation replaces the stub with a `pubspec_overrides.yaml` (git-ignored):

```yaml
dependency_overrides:
  fjelia_service:
    path: ../fjelia-service   # your own implementation of the same API
```

To work on fjelia-core together with the app, check it out next to this
repository and add to the same file:

```yaml
  fjelia_core:
    path: ../fjelia-core/packages/fjelia_core
  fjelia_service_api:
    path: ../fjelia-core/packages/fjelia_service_api
```

Without it everything else works as described above.

## Disclaimer

- **Not a medical device.** Values and recommendations (recovery, readiness,
  blood pressure, training advice) are informational. Talk to a doctor about
  health concerns and before changing your training because of this app.
- **Unofficial integrations.** Some connections, among them the Bluetooth
  imports for WHOOP bands and Hilo pods, are not provided or supported by the
  device makers or services. They can change or stop working at any time and
  may be subject to those services' terms. Use them only with your own
  accounts and devices, at your own risk.
- **Trademarks.** Fjelia is **not affiliated with, endorsed by or sponsored
  by** Garmin, Polar, Suunto, COROS, MyWhoosh, Renpho, Hilo, WHOOP, Matrix,
  Strava, Omron, Concept2 or Apple. All trademarks belong to their owners.

## Third-party code

`third_party/foundation_models_framework` is a vendored copy of the
`foundation_models_framework` Flutter plugin with local patches for newer
Xcode SDKs; see its [LICENSE](third_party/foundation_models_framework/LICENSE).
`third_party/flutter_blue_plus` is version 1.34.5 of that plugin with a patch
for iOS that ends its constant timer; see its
[LICENSE](third_party/flutter_blue_plus/LICENSE) (BSD).
Other dependencies are listed in `pubspec.yaml` under their own licenses.

## License

Fjelia is free software: you can redistribute it and/or modify it under the
terms of the GNU General Public License as published by the Free Software
Foundation, either version 3 of the License, or (at your option) any later
version (`GPL-3.0-or-later`). It is distributed in the hope that it will be
useful, but **without any warranty**; see [LICENSE](LICENSE).

Copyright (C) 2026 Alex Ebeling-Hoppe.

- **Name and logo.** The GPL covers the code and artwork in this repository. It
  does not grant the right to use the name "Fjelia" or its logo to identify a
  fork or derivative app — please choose your own name and icon.
- **Third-party code and data.** Dependencies keep their own licenses (BSD, MIT,
  Apache-2.0, MPL-2.0; all compatible with GPL-3.0). The app's *Licenses* page
  lists them. The vendored plugin in `third_party/` is MIT-licensed.

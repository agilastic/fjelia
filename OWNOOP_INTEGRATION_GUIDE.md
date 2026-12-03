# Ownoop Integration Guide for fjelia

## Active scope and implementation — 2026-12-01

User instruction: **direct WHOOP BLE sync using the NOOP protocol, no CSV
import**. The previous CSV implementation and its UI/tests have been removed;
Strava's original importer is unchanged. The older CSV phase below is historical
planning only and must not be implemented.

Implemented in this pass:

- Shared protocol: `fjelia_core/services/ownoop_framing.dart` validates both CRCs,
  exact lengths and bounded fragmented frames. WHOOP 5 uses the corrected
  eight-byte header and four-byte command padding. `ownoop_protocol.dart`
  decodes recognized history records, metadata, clock and battery responses.
  This is an independent Dart implementation of documented wire facts;
  NOOP application code or analytics models are not bundled.
- App transport: `lib/services/ownoop_ble_transport.dart` discovers both vendor
  services, uses Android bonding or Apple confirmed-write bonding, then
  subscribes to custom channels and the standard HR profile. Each custom
  characteristic has its own frame assembler. Existing Apple background-mode
  and Bluetooth permissions are reused; old Android versions request location
  permission for scanning.
- Session: `ownoop_sync_service.dart` runs setup once per connection, sends
  history request 22, and echoes each HISTORY_END's exact eight-byte block in
  command 23. The serialized receive queue persists a complete chunk **before**
  its confirmed ACK. Corruption, disconnection, storage failure, cancellation,
  incomplete fragments and idle timeouts prevent acknowledgement/completion.
  Concurrent sync requests share one session. Unconfirmed history is requested
  again on reconnect; raw chunks and HR samples deduplicate on replay.
- Storage: `ownoop_history_store.dart` atomically archives all offload frames as
  content-addressed gzip JSON in Application Support `whoop_history/`. Unknown
  firmware layouts, optical registers, R-R and motion remain losslessly raw.
  Recognized WHOOP 4 versions 5/7/9/12/24 and WHOOP 5 v18 supply HR samples to
  the existing heart-rate history. Raw sensor registers are not substituted for
  calibrated SpO₂, baseline-relative temperature, sleep stages or recovery.
- UI: Settings → Connections → Ownoop has scanning, pairing, sync, progress,
  live HR/R-R during the transfer, battery, last completed sync, cancel and
  forget. The opt-in WHOOP 5 switch writes persistent R22 sensor flags only
  when the athlete explicitly syncs; turning it off does not undo earlier
  device changes. Routine sync does not write those flags.
- App sync requests WHOOP locally before the cloud connectivity check, so
  offline syncing works. Long history transfers run independently of the
  cloud progress indicator and expose their state in Connections.
- App backups include the raw archives. Restore accepts only hash-shaped
  archive paths and preserves existing raw history. Restore and data wipe
  cancel active/pending WHOOP sync before replacing data. BLE pairings are
  device-local and excluded from backup.

Current limits: no physical WHOOP validation has been performed. WHOOP 5/MG
firmware differences need hardware acceptance. Live readings stop when the
transfer disconnects. Sleep staging, SpO₂/recovery calculation, activity
inference and raw-PPG research capture are separate work. Raw WHOOP history
and `heart_rate_samples` remain local to the phone (the shared sync policy
already classifies raw HR as device-only); they are portable through backups,
not nearby desktop sync. New core files currently use the local path overrides;
commit/pin the app and core together before a public build.

Reference checked: NOOP revision
`781a2b758a39eec33fed6839e7902566e04722d2`, especially
[the BLE protocol description](https://github.com/brassdillo/NOOP/blob/781a2b758a39eec33fed6839e7902566e04722d2/docs/BLE_REVERSE_ENGINEERING.md).
The separate in-progress `fjelia_sync` media changes were preserved.

Verification: **80 focused tests passed** across protocol, session, storage,
provider cancellation, pairing UI, backup, architecture and localization suites.
Targeted analysis reports no issues after formatting fixes. Existing backup
tests emit their usual Drift multiple-instance and missing media-plugin logs;
the WHOOP archive round trip uses real temporary files and passes. No native
build or physical strap session was performed.

## Overview

This document outlines the plan for adding WHOOP strap support to the fjelia mobile app, including:
1. Direct WHOOP history transfer and live HR over BLE
2. WHOOP protocol integration (using NOOP’s documented wire facts)
3. PPG-based sleep staging using pretrained models
4. Integration with fjelia's existing data model and sync

## Background

### NOOP (WHOOP Reverse Engineering)
- **Repo:** https://github.com/brassdillo/NOOP (forked from muftiarfan/noop)
- **License:** PolyForm Noncommercial 1.0.0
- **Platforms:** macOS, Android, iOS
- **Hardware:** WHOOP 4.0 (supported), WHOOP 5.0/MG (experimental)
- **Protocol:** Encrypted BLE, CRC8/CRC16, "puffin" packet types
- **Data:** HR, R-R intervals, SpO₂, skin temp, respiratory rate, accelerometer, battery, events

### Sleep Staging Models
- **SleepPPG-Net2** (Kotzen et al., 2024): Raw PPG → 4-class sleep staging, κ=0.75
  - Repo: https://github.com/bermuchin/sleepPPG-Net (training only, no pretrained weights)
  - Paper: https://arxiv.org/abs/2404.06869
- **MADSOLSEN/SleepStagePrediction**: PPG + accelerometer → 4-class, pretrained model available
  - Repo: https://github.com/MADSOLSEN/SleepStagePrediction
  - Paper: https://ieeexplore.ieee.org/document/9813567
  - Uses U-Net inspired architecture with STFT spectrograms

### fjelia Existing Infrastructure
- **BLE:** `flutter_blue_plus` ^1.34.5
- **Sleep staging:** `EcgSleepStagingService` (ONNX, Polar H10 ECG 130 Hz)
- **Data model:** `activity_records`, `sleep_records`, `hrv_records`, `wellness_records`
- **Sync:** Phone ↔ Desktop via `fjelia_sync`
- **Storage:** Drift (SQLite)

## Historical phase 1: CSV import — excluded by user instruction

### Goal
Import WHOOP CSV exports into fjelia's database, like NOOP does.

### WHOOP CSV Format
WHOOP exports include:
- `physiological_cycles.csv` — recovery, HRV, RHR, SpO2, skin temp, respiratory rate
- `sleeps.csv` — sleep sessions, stages, efficiency
- `workouts.csv` — exercise sessions with strain, HR
- `journal_entries.csv` — daily journal entries

### Implementation
1. Add a WHOOP CSV importer service (`lib/services/ownoop_import_service.dart`)
2. Parse CSV headers (tolerant, like NOOP's `OwnoopExportImporter`)
3. Map to fjelia's existing tables:
   - `physiological_cycles.csv` → `wellness_records` + `hrv_records`
   - `sleeps.csv` → `sleep_records`
   - `workouts.csv` → `activity_records`
4. Add UI in Data Sources screen
5. Handle unit normalization (SpO2 fraction → %, etc.)

### Estimated effort: 1-2 weeks

## Phase 2: WHOOP BLE Live HR (Medium effort)

### Goal
Stream basic heart rate from WHOOP strap via standard Bluetooth HR profile (no encrypted protocol needed).

### Implementation
1. Add WHOOP device detection in BLE scan
2. Connect via standard Bluetooth Heart Rate Service (0x180D)
3. Stream HR to `hrv_records` or a live HR provider
4. Show in Live view

### Estimated effort: 1-2 weeks

## Phase 3: Full WHOOP Protocol (High effort)

### Goal
Implement NOOP's reverse-engineered WHOOP BLE protocol to read all biometric data.

### Protocol Details (from NOOP)
- **WHOOP 4.0:** CRC8 (poly 0x07), service `61080001-...`
- **WHOOP 5.0/MG:** CRC16-Modbus, "puffin" packet types, service `fd4b0001-...`
- **Frame format:** Header check + payload + CRC
- **Bonding:** Standard BLE pairing (LE Secure Connections). **No application-layer encryption** — data is sent in cleartext over the encrypted BLE link. CRC is for integrity, not confidentiality.
- **Data types:** HR, R-R intervals, SpO₂, skin temp, respiratory rate, accelerometer/gravity, battery, events
- **History offload:** Strap stores ~14 days, offloads automatically

### Encryption: None (application layer)
NOOP does NOT reverse-engineer any encryption algorithm. The "encryption" is just standard BLE bond encryption (AES-CCM at the link layer, as used by every BLE device). The WHOOP protocol itself uses CRC checks (CRC8/CRC16) for data integrity only. The data payloads are in cleartext. This significantly reduces the technical and legal complexity of porting the protocol. The main barrier is the BLE bonding flow (single bond per device, strap held by official app conflicts).

### Implementation
1. Port NOOP's `OwnoopProtocol` Swift code to Dart
   - Frame parsing (CRC8, CRC16-Modbus, zlib CRC-32)
   - Command/event/packet decode
   - Historical stream reassembly
2. Implement bonding flow (single bond, encrypted)
3. Implement data collection pipeline
4. Map to fjelia's database tables
5. Handle WHOOP 5.0/MG pairing (tap-to-pair, bond conflicts)

### Estimated effort: 2-4 months

## Phase 4: PPG Sleep Staging (High effort, research)

### Goal
Add PPG-based sleep staging using a pretrained model, leveraging WHOOP's PPG sensor.

### Model Options

#### Option A: MADSOLSEN/SleepStagePrediction
- **Inputs:** PPG + accelerometer (STFT spectrograms)
- **Classes:** Wake, light, deep, REM (4-class)
- **Pretrained model:** Available
- **Architecture:** U-Net inspired CNN
- **Performance:** κ=0.745, 83.3% accuracy (MESA)
- **Repo:** https://github.com/MADSOLSEN/SleepStagePrediction

#### Option B: SleepPPG-Net2
- **Inputs:** Raw PPG (34.13 Hz)
- **Classes:** Wake, light, deep, REM (4-class)
- **Pretrained model:** Not available (training required)
- **Performance:** κ=0.75 (source), 0.57-0.74 (target)
- **Repo:** https://github.com/bermuchin/sleepPPG-Net

### Implementation (Option A recommended)
1. Download pretrained model from repo
2. Convert PyTorch → ONNX → TFLite (like existing EcgSleepStagingService)
3. Implement PPG+ACC data pipeline:
   - Capture PPG from WHOOP BLE (raw signal, ~256 Hz)
   - Capture accelerometer (3-axis)
   - Compute STFT spectrograms
   - Normalize and feed to model
4. Create `PpgSleepStagingService` (parallel to `EcgSleepStagingService`)
5. Map outputs to fjelia's `sleep_records` table
6. Add UI in Sleep screen

### Key differences from ECG model
- ECG model: Polar H10, 130 Hz, ECG-only, ONNX
- PPG model: WHOOP, PPG+ACC, spectrogram input, TFLite
- Different data pipeline, different model format, different inference

### Estimated effort: 2-3 months

## Integration Points with fjelia

### Database
- `activity_records` — WHOOP workouts
- `sleep_records` — WHOOP sleep sessions
- `hrv_records` — R-R intervals, HRV
- `wellness_records` — recovery, SpO2, skin temp, respiratory rate
- `day_score_records` — daily strain, recovery scores

### Sync
- Direct BLE history currently stays on the phone and is included in backups.
- Existing raw HR samples are device-only in `fjelia_sync`.
- Future derived daily health records can use the existing shared summary tables;
  desktop raw-history transfer is not implemented.

### UI
- New "WHOOP" section in Data Sources
- Live HR view for WHOOP
- Sleep staging results in Sleep screen
- Health metrics in Health screen

## Recommended Order

1. **Direct BLE protocol sync (Phases 2 and 3)** — current requested work
2. **PPG sleep staging (Phase 4)** — later research

CSV import is out of scope by explicit user instruction.

## Notes

- WHOOP's PPG is not ECG — the existing H10 sleep model won't transfer
- NOOP is Swift/SwiftUI — protocol must be ported to Dart
- SleepPPG-Net2 needs training data (NSRR approval) and compute (GPU)
- MADSOLSEN model has pretrained weights but trained on clinical PSG, not WHOOP
- fjelia's existing `flutter_onnxruntime` and `flutter_blue_plus` infrastructure can be reused
- The reconciliation safety net (count+checksum) already handles data integrity

## References

- NOOP: https://github.com/brassdillo/NOOP
- SleepPPG-Net2: https://arxiv.org/abs/2404.06869, https://github.com/bermuchin/sleepPPG-Net
- MADSOLSEN/SleepStagePrediction: https://github.com/MADSOLSEN/SleepStagePrediction
- SleepPPG-Net original: https://ieeexplore.ieee.org/document/9965588/

# Phase 1 — Perception validation record

**Status:** Not run. Complete [Phase 0](phase-0-electronics.md) first. Follow [Labs 08–13](../docs/build-guide/README.md) and the [PRD v1](../docs/PRD_v1.md) plus [PRD v2](../docs/PRD_v2.md). Record actual results; no numbers in this template establish performance.

## 1. Configuration

| Field | Actual value |
|---|---|
| Date, tester, firmware commit | |
| Board and breakout SKUs | |
| Lighting / alignment / distance / angle | |
| Sensor settings and calibration version | |
| Data and log locations | |

## 2. Diagnostic experiments (Lab 08–09)

| Object ID / type | Distance | Angle | Sample count | Valid fraction | Depth/error summary | Sigma / signal summary | Decision / log |
|---|---|---|---|---|---|---|---|
| Labeled can (diagnostic) | | | | | | | |
| Matte cardboard (diagnostic control) | | | | | | | |

Repeat rows for the planned near/far distances and 2–3 angles (0° and one/both ±20°). Save per-sample `target_status`, `range_sigma_mm`, `signal_per_spad_kcps` and raw range. Note any fallback settings, modified props or lighting experiments. Diagnostic props are excluded from calibration and formal acceptance sets.

## 3. Calibration and threshold freeze (Labs 09–12)

| Calibration ID | True class/color | Measurements / actual dimensions | Derived features | Reliability outcome | Raw log |
|---|---|---|---|---|---|
| | | | | | |

| Required criterion / color rule | Selected measurement & unit | Validity threshold / range | Source calibration evidence |
|---|---|---|---|
| WidthMatch | | | |
| HeightMatch | | | |
| CylinderMatch | | | |
| Color classification | | | |

Record candidate-only features, limitations, and any approved PRD changes separately. Include alignment, zones-on-target, width/height error, color lighting choice, sigma/signal/repeatability/freshness limits, LED task-complete decision and frozen firmware/configuration revision.

## 4. Independent acceptance (Lab 13)

Specify planned number of trials and equal CAN/NOT-CAN counts in advance. Record unseen real unmodified object IDs, including easy and tricky negatives. Add a row for every trial (including UNKNOWN). Never remove failures or use diagnostic/calibration objects here.

| Trial ID | Object ID | True class | True color if applicable | Predicted class | Predicted color | Correct CAN/NOT-CAN? | LED/log/fault evidence |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

| Metric | Actual |
|---|---|
| Total planned/run | |
| CAN / NOT-CAN trial counts | |
| Correct CAN / correct NOT-CAN | |
| UNKNOWN count and rate | |
| CAN/NOT-CAN accuracy (correct / all trials × 100%) | |
| Supported color results (separate) | |
| Discrepancies and limitations | |

## 5. Gate (PRD v1 §7.8, v2 superseding requirements)

- [ ] Stationary ESP32 with both sensors and LEDs works; Phase 0 passed.
- [ ] Color and spatial measurements, reliability definitions and required geometric criteria documented and implemented.
- [ ] CAN/NOT CAN/UNKNOWN and supported color outputs demonstrated; LED state machine (including stationary completion) and logs work.
- [ ] Calibration/diagnostic/acceptance sets separated, thresholds frozen before acceptance.
- [ ] Equal CAN/NOT-CAN trials with easy and tricky negatives; real unmodified independent acceptance objects.
- [ ] Accuracy ≥70%; UNKNOWN counted incorrect and reported separately.
- [ ] Setup, run logs, thresholds, limitations, failures and decisions recorded.

**Outcome:** Pending. If the gate fails, preserve the original run, document rework, and test a fresh independent set if previous results informed tuning. Phase 2 mobility is not required for this gate.

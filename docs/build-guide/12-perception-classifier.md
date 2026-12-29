# Lab 12 — Build the perception classifier

**Time:** 3–5 blocks · **Prerequisite:** Labs 09–11; required features supported or explicitly resolved · **Goal:** combine validated measurements into a reliable three-state classifier, LED output and log.

[Previous: cylinder geometry](11-cylinder-geometry.md) · [Learning path](README.md) · [Next: perception gate](13-perception-acceptance.md)

## Why this matters

The robot must distinguish a negative result from insufficient evidence. A faulty sensor reading should never be treated as proof that an object isn't a can.

## Gear

Validated stationary ESP32 rig, calibrated sensors and LED circuit, calibration dataset, firmware workspace and serial logging.

## Learn

- [ ] [PRD v2 §4–5](../PRD_v2.md) · reliability checks, classification rules and non-blocking LED states.
- [ ] [PRD v1 §6.4–6.5 and §8.3](../PRD_v1.md) · classification, logging and software modules.
- [ ] [Learn Embedded Systems: firmware architecture and testing](https://github.com/erinjense/Learn-Embedded-Systems/blob/master/docs/phase-3-professional/09-firmware-architecture.md).

## Do

- [ ] **Freeze the rule design before formal testing.** Use only calibration data to derive reliable ranges for required geometry criteria and reliability thresholds: zone target status, range sigma, sample-to-sample variation, signal strength and freshness. Choose sample count/window and document each value. Keep the color pipeline separate from CAN identity.
- [ ] **Implement small functions.** Acquire sensor data; check quality; calculate supported features; evaluate required criteria; classify color; produce LED state; log. First evaluate reliability for all required geometric criteria, then evaluate geometry:

```text
if any required criterion is unreliable: UNKNOWN
else if all required criteria pass:      CAN
else:                                   NOT CAN
```

  Test each branch with in-memory test inputs, including stale/missing and partially unreliable data. These are development tests, not independent accuracy trials.
- [ ] **Connect status output.** Implement the PRD's state table: CAN + supported color → solid matching RGB; CAN + unknown color → cycling RGB; NOT CAN → solid white; UNKNOWN → flashing white. Resolve and document a distinct stationary task-complete indication before implementing it. Use elapsed-time scheduling rather than a blocking LED delay so the measurement loop continues; confirm by checking timestamps while LEDs change.
- [ ] **Log and verify.** Log true/predicted labels when testing, RGBC, depth grid, zone validity/sigma/signal, feature values, criterion reliability, thresholds/version, sensor settings, lighting, distance and errors. Run calibration cases and a controlled fault case. Save the working firmware version and state records; don't claim acceptance yet.

## Check yourself

- If width is outside the can range but the required cylinder measurement is unreliable, why is the result UNKNOWN under PRD v2?
- Why does the color sensor not vote on CAN identity?
- Why would blocking delays interfere with sensor freshness?

## Done when

- [ ] Both classification pipelines, all required LED/output states and logging work on calibration runs; fault tests prove unreliable evidence returns UNKNOWN. All selected criteria, settings and thresholds are documented and frozen before Lab 13.

<details>
<summary>Go deeper (optional)</summary>

Write a table-driven unit test for the boolean reliability and feature inputs. Explain why hardware tests remain necessary even when every software test passes.

</details>

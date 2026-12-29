# Mr. Gomi Bot — Build Guide

A hands-on path from a breadboard to a validated stationary perception prototype. Use **one ESP32**, one lab at a time. Mobility and can collection (Phase 2) are pending.

## Start here

- Read the [bill of materials](../../hardware/BOM.md) and [manufacturer datasheets](../../hardware/datasheets/README.md).
- Use the [Phase 0 requirements](../../hardware/phase-0-electronics.md) and [bench validation record](../../tests/phase-0-electronics.md) as the source of truth for completion.
- Follow the labs in order. Exact ESP32 and breakout board models, firmware versions and some accessory parts must still be confirmed; do not guess pin assignments.

## Learning path

Times are planning estimates in active work blocks of 25–45 minutes. Allow additional time for obtaining parts, tool installation or debugging. Check off a lab only when its definition of done is supported by actual evidence.

### Phase 0 — Electronics and hardware validation

- [ ] [01 · Know your hardware](01-identify-components.md) — Parts identified, specifications recorded, safe wiring plan · 1–2 blocks · HW-03/04
- [ ] [02 · Light an LED](02-led-circuit.md) — Calculated and measured LED circuits · 2–3 blocks · HW-01
- [ ] [03 · Bring up the ESP32](03-esp32-bring-up.md) — Known-good firmware and serial output · 1–2 blocks · HW-03
- [ ] [04 · Read color](04-color-sensor.md) — Fresh RGBC measurements · 1–2 blocks · HW-02/03
- [ ] [05 · Read depth](05-tof-sensor.md) — Fresh 8×8 range and status data · 2–3 blocks · HW-02/03
- [ ] [06 · Put the sensors together](06-integrate-sensors.md) — One ESP32, two buses, fresh data from both · 2–3 blocks · HW-02/03
- [ ] [07 · Pass the electronics gate](07-electronics-validation.md) — All Phase 0 requirements pass with evidence · 1–2 blocks · HW-01–04

### Phase 1 — Perception and classification

Start only after the electronics gate passes. Use the same validated ESP32 rig, and keep all diagnostic props, calibration objects and formal acceptance objects separate.

- [ ] [08 · Can the depth sensor see a shiny can?](08-validate-depth.md) — Documented ToF reflectance experiment and decision gate · 3–5 blocks
- [ ] [09 · Identify color](09-classify-color.md) — Experimentally tuned RGBC color classification · 2–4 blocks
- [ ] [10 · Measure object dimensions](10-object-dimensions.md) — Calibrated width/height and zone resolution · 3–5 blocks
- [ ] [11 · Investigate can geometry](11-cylinder-geometry.md) — Evidence for or against curvature and cylinder features · 3–5 blocks
- [ ] [12 · Build the perception classifier](12-perception-classifier.md) — CAN/NOT CAN/UNKNOWN, LED states and logging · 3–5 blocks
- [ ] [13 · Pass the perception gate](13-perception-acceptance.md) — Independent balanced test and complete PRD evidence · 2–4 blocks

### Phase 2 — Mobile robotics (pending)

Movement, autonomous search/navigation, approach and can collection/disposal are not yet lesson-planned. Define the Phase 2 scope after the Phase 1 gate, resolve the [collection contingency decision](../decisions.md), then create the next course track. No motors or drivetrain are needed for Labs 01–13.

## Your workflow

1. **Learn:** read only the linked resource sections necessary for this lab.
2. **Build:** follow the checkboxes and stop at the next checkpoint.
3. **Measure and verify:** record what actually happened and answer the self-check questions in your own words.

If you are stuck for about 15 minutes: stop changing things, record the symptom and last working state, power off if investigating wiring, then ask for help. One failed checkpoint is enough to stop the session. Resume from the first unchecked action rather than restarting the lab.

**End each session:** record date, lab/step, what worked, what is blocked, and the next action. Take a photo of the powered-off wiring or save a serial-log snippet when useful. Keep measurements in the validation record or versioned lab notes, not in chat alone.

## Scope

This guide covers Phase 0 through Phase 1 and stops at the stationary perception MVP. The [Phase 1 perception requirements](../PRD_v2.md) and independent ≥70% CAN/NOT-CAN target determine whether perception is finished. Use the [Phase 1 test record](../../tests/phase-1-perception.md) for evidence. Phase 2 is intentionally pending. No firmware implementation or completed physical tests are claimed by these lessons.

Lesson organization is inspired by Erin Jense's [Learn Embedded Systems](https://github.com/erinjense/Learn-Embedded-Systems), particularly [Electronics Foundations](https://github.com/erinjense/Learn-Embedded-Systems/blob/master/docs/phase-1-foundations/01-electronics.md). The Mr. Gomi Bot exercises and acceptance gates are original and project-specific.

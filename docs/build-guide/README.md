# Mr. Gomi Bot — Build Guide

A hands-on path from a breadboard to a working ESP32 sensor rig. Use **one ESP32**, one lab at a time. The goal of this track is electrical readiness, not a finished autonomous robot.

## Start here

- Read the [bill of materials](../../hardware/BOM.md) and [manufacturer datasheets](../../hardware/datasheets/README.md).
- Use the [Phase 0 requirements](../../hardware/phase-0-electronics.md) and [bench validation record](../../tests/phase-0-electronics.md) as the source of truth for completion.
- Follow the labs in order. Exact ESP32 and breakout board models, firmware versions and some accessory parts must still be confirmed; do not guess pin assignments.

## Learning path

Times are planning estimates in active work blocks of 25–45 minutes. Allow additional time for obtaining parts, tool installation or debugging. Check off a lab only when its definition of done is supported by actual evidence.

- [ ] [01 · Know your hardware](01-identify-components.md) — Parts identified, specifications recorded, safe wiring plan · 1–2 blocks · HW-03/04
- [ ] [02 · Light an LED](02-led-circuit.md) — Calculated and measured LED circuits · 2–3 blocks · HW-01
- [ ] [03 · Bring up the ESP32](03-esp32-bring-up.md) — Known-good firmware and serial output · 1–2 blocks · HW-03
- [ ] [04 · Read color](04-color-sensor.md) — Fresh RGBC measurements · 1–2 blocks · HW-02/03
- [ ] [05 · Read depth](05-tof-sensor.md) — Fresh 8×8 range and status data · 2–3 blocks · HW-02/03
- [ ] [06 · Put the sensors together](06-integrate-sensors.md) — One ESP32, two buses, fresh data from both · 2–3 blocks · HW-02/03
- [ ] [07 · Pass the electronics gate](07-electronics-validation.md) — All Phase 0 requirements pass with evidence · 1–2 blocks · HW-01–04

## Your workflow

1. **Learn:** read only the linked resource sections necessary for this lab.
2. **Build:** follow the checkboxes and stop at the next checkpoint.
3. **Measure and verify:** record what actually happened and answer the self-check questions in your own words.

If you are stuck for about 15 minutes: stop changing things, record the symptom and last working state, power off if investigating wiring, then ask for help. One failed checkpoint is enough to stop the session. Resume from the first unchecked action rather than restarting the lab.

**End each session:** record date, lab/step, what worked, what is blocked, and the next action. Take a photo of the powered-off wiring or save a serial-log snippet when useful. Keep measurements in the validation record or versioned lab notes, not in chat alone.

## Scope

This guide stops at Phase 0. The [Phase 1 perception requirements](../PRD_v2.md) and independent ≥70% CAN/NOT-CAN target remain a separate gate. No firmware implementation or completed physical tests are claimed by these lessons.

Lesson organization is inspired by Erin Jense's [Learn Embedded Systems](https://github.com/erinjense/Learn-Embedded-Systems), particularly [Electronics Foundations](https://github.com/erinjense/Learn-Embedded-Systems/blob/master/docs/phase-1-foundations/01-electronics.md). The Mr. Gomi Bot exercises and acceptance gates are original and project-specific.

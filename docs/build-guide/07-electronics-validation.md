# Lab 07 — Pass the electronics gate

**Time:** 1–2 blocks (plus any rework) · **Prerequisite:** Labs 01–06 · **Goal:** prove Phase 0 with measured results, not just a successful upload.

[Previous: integrate sensors](06-integrate-sensors.md) · [Learning path](README.md) · [Next: validate depth](08-validate-depth.md)

## Why this matters

A working demonstration is not the same as a verified engineering design. This gate makes the electrical setup repeatable before geometry and classification are introduced.

## Gear

Integrated sensor rig, approved LED circuits, multimeter, chosen supply and [bench validation record](../../tests/phase-0-electronics.md).

## Learn

- [ ] [Phase 0 requirements](../../hardware/phase-0-electronics.md) · HW-01–04 and the definition of done.
- [ ] [Current PRD](../PRD_v2.md) · distinguish the electronics gate from the later classifier acceptance gate.

## Do

- [ ] **Verify outputs (HW-01).** Test the actual GPIO/driver-connected RGB and white channels, including combinations/indications the specified LED state machine needs. Record measured currents and brightness; confirm individual and total limits. Use a small test routine, not a finished classifier.
- [ ] **Verify communication (HW-02).** Repeat the one-ESP32 integration, restart and fault evidence; record topology, measured or documented pull-ups, compatible bus speed and exact addresses. Confirm fresh data from both, no observed contention or timeouts in the recorded test, and explicit error handling.
- [ ] **Verify power and traceability (HW-03/04).** Check wiring, measured supply rails during combined operation, power budget and pin limits; record manufacturer document/revision/page and measured result for each design decision.
- [ ] **Review the gate.** Complete every test row/checklist item. Record evidence, unresolved faults and next actions. If any requirement fails, stop and return to its corresponding lab.

## Check yourself

- Which measurements prove that the LED/current limits were respected?
- What evidence shows that both sensors are reporting independently and reliably?
- If Phase 0 passes, does that establish the 70% classifier accuracy target? Explain.

## Done when

- [ ] HW-01, HW-02, HW-03 and HW-04 each pass with actual bench evidence. The repository records the firmware revision, exact hardware, observations and any limitations. Update the open decisions only when the evidence is recorded.

**Next:** Start [Lab 08 — validate depth on shiny cans](08-validate-depth.md) on the validated rig. The ≥70% independent acceptance test is still ahead.

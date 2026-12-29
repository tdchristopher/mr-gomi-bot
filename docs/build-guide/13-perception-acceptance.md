# Lab 13 — Pass the perception gate

**Time:** 2–4 blocks (plus rework if needed) · **Prerequisite:** Labs 08–12 complete · **Goal:** verify the stationary perception MVP against its original acceptance requirements.

[Previous: perception classifier](12-perception-classifier.md) · [Learning path](README.md)

## Why this matters

A classifier that recognizes objects used during tuning may not recognize new ones. An independent test measures performance on previously unseen physical objects under documented conditions.

## Gear

Validated stationary rig, frozen firmware/settings, independent real cans and NOT-CAN objects (easy and tricky negatives), labels/trial log and ruler/fixture.

## Learn

- [ ] [PRD v1 §7 — Testing & acceptance criteria](../PRD_v1.md#7-testing--acceptance-criteria).
- [ ] [PRD v2 §6 — Testing & data hygiene](../PRD_v2.md#6-testing--data-hygiene).
- [ ] [Phase 1 test record](../../tests/phase-1-perception.md) · diagnostic, calibration and independent acceptance evidence.

## Do

- [ ] **Declare the test before running it.** Choose a balanced independent acceptance set, e.g. 10 CAN and 10 NOT-CAN trials, including easy and tricky negatives. Use real unmodified objects not involved in threshold tuning; no diagnostic props. Prefer distinct physical objects, and record object ID when repeating the same item so trials are not mistaken for independent specimens. Fix the conditions, trial count, firmware commit, settings and threshold version before opening the set.
- [ ] **Run every trial.** Record ground-truth CAN/NOT-CAN and supported true color, predicted states, measurements, LED behavior, faults and limitations. Keep difficult objects and UNKNOWN outcomes in the data. Do not adjust thresholds, delete a failed trial, or replace an object because of the result.
- [ ] **Calculate the results.** CAN/NOT-CAN accuracy = (correct CAN + correct NOT-CAN) / all trials × 100%. UNKNOWN is incorrect and stays in the denominator; report its rate separately. At 20 trials, the 70% target requires at least 14 correct. Also report performance by true class and supported-color results separately (no new numerical color threshold is assumed); can identity and color are separate requirements.
- [ ] **Review the MVP gate.** Complete the test record and the PRD definition-of-done checklist: working stationary sensors, supported geometry, independent/balanced test, ≥70% accuracy, UNKNOWN diagnostics, color output, LED state machine, data log and documented limitations. If the gate fails, record it as failed. Return to calibration, mark the old acceptance data as no longer independent if used to tune, freeze a new version, and use a fresh independent object set for the next official run.

## Check yourself

- With 14 correct, 4 incorrect and 2 UNKNOWN out of 20, what are the accuracy and UNKNOWN rate?
- Why can't a cardboard-wrapped diagnostic can count toward formal acceptance?
- Why can't we tune thresholds on the formal test set and claim its score as independent?

## Done when

- [ ] The PRD's stationary perception Definition of Done is met with recorded measurements and independent results of at least 70%. If any required evidence is absent or the target is not met, Phase 1 remains open.

**Phase 2 pending:** passing this gate finishes the stationary perception MVP. Movement, navigation, approach and can collection need a separate scope and course track later.

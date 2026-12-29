# Lab 08 — Can the depth sensor see a shiny can?

**Time:** 3–5 blocks · **Prerequisite:** Phase 0 passed · **Goal:** determine whether the depth sensor provides trustworthy readings from a real soda can.

[Previous: electronics gate](07-electronics-validation.md) · [Learning path](README.md) · [Next: identify color](09-classify-color.md)

## Why this matters

A shiny surface can redirect infrared light away from the sensor. Before deriving geometry, compare its readings with a matte surface that reflects light more predictably.

## Gear

Validated ESP32 rig, VL53L5CX, multimeter if troubleshooting, printed-label soda can, matte painted cardboard, ruler/tape measure, angle guide and stable mounting surface.

## Learn

- [ ] [PRD v2 §3.1 — ToF vs. shiny metal](../PRD_v2.md#31-tof-vs-specular-metal-test-new-precedes-all-geometry-work).
- [ ] [VL53L5CX datasheet, p. 4](https://www.st.com/resource/en/datasheet/vl53l5cx.pdf#page=4) · distance and field of view; [ST user manual](https://www.st.com/resource/en/user_manual/um2884-a-guide-to-using-the-vl53l5cx-multizone-timeofflight-ranging-sensor-with-wide-field-of-view-ultra-lite-driver-uld-stmicroelectronics.pdf) · ranging data and target status.

## Do

- [ ] **Set up the experiment.** Define near/far distances within the actual planned operating range, and 0° plus one or both ±20° angles. Record fixed sensor settings, lighting, target alignment and ground-truth distance. Treat these comparison objects as diagnostic-only; do not reuse them in classifier calibration or acceptance.
- [ ] **Collect matched data.** At each distance/angle, measure the center of the labeled can and the matte control separately without changing other conditions. Record 50–100 fresh samples for each object per condition: raw distance, zone/target ID, `target_status`, `range_sigma_mm`, `signal_per_spad_kcps`, timestamp and sensor settings.
- [ ] **Compare and decide.** Calculate fraction of valid readings, representative depth/error versus measured distance, sigma, signal strength and repeatability. Comparable can/control reliability supports advancing to geometry; valid but noisy zones make curvature/width-consistency candidates only. If zones go invalid, test the PRD's ordered fallback ladder: longer integration time → lower ranging frequency → closer target → matte center strip for diagnostic/MVP use only, with the limitation documented. Repeat under the updated settings; do not hide failures.
- [ ] **Record.** Save raw data, condition summaries and the selected PRD decision-gate outcome in the [Phase 1 test record](../../tests/phase-1-perception.md). Mark the corresponding [open decision](../decisions.md) only when evidence exists.

## Check yourself

- What makes the matte cardboard a useful control?
- Why does a stronger signal not prove that an object is a can?
- What is the difference between an invalid reading and a noisy but valid reading?

## Done when

- [ ] The matched experiment is complete and an evidence-based decision is recorded: continue, restrict candidate features, or resolve the depth sensor limitation. Do not start geometric thresholds if reliable measurements are still unavailable.

<details>
<summary>Go deeper (optional)</summary>

Compare the repeatability (variation between samples) to the sensor's reported uncertainty. Are they measuring exactly the same thing?

</details>

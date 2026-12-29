# Lab 09 — Identify color

**Time:** 2–4 blocks · **Prerequisite:** Lab 08 and verified color sensor · **Goal:** classify supported colors using experimentally derived RGBC thresholds.

[Previous: validate depth](08-validate-depth.md) · [Learning path](README.md) · [Next: object dimensions](10-object-dimensions.md)

## Why this matters

The TCS34725 reports counts, not the words red, green or blue. Lighting, distance, gain and exposure can change those counts. Your classifier must learn the difference between a color and an unreliable measurement.

## Gear

Validated one-ESP32 rig, TCS34725 and ToF sensors, consistent illumination, real red/green/blue calibration cans, light shield and stable fixture.

## Learn

- [ ] [PRD v1 §4.1–4.2 and §6.1](../PRD_v1.md) · color sensing, ambient light and functional requirements.
- [ ] [TCS3472 datasheet](https://look.ams-osram.com/m/7ec5bcc3e40679be/original/TCS3472-DS000390.pdf) · gain/integration time and RGBC data.
- [ ] [PRD v2 §3.4](../PRD_v2.md#34-sensor-co-registration) · make sure the two sensors see the same object.

## Do

- [ ] **Set up controlled light.** Align the two sensors on the same target area; test on-center and off-center. Record alignment, distance, angle, illumination, gain and integration time. Compare normal ambient light + controlled illumination against light-shielded + controlled illumination using diagnostic props if needed; do not count props in calibration or acceptance.
- [ ] **Collect calibration data.** Use a labeled real-can calibration set (multiple real examples where possible). For each color, collect repeat readings at controlled distance/angle and compare mean/variation. Mark ineffective/saturated or missing measurements. Keep a different physical-object set reserved for formal acceptance.
- [ ] **Implement a color rule.** Compare channel counts and, if supported, a normalized ratio such as R/C (never divide when Clear is zero or invalid). Choose a measurement-validity rule and color thresholds from calibration data, record their rationale, and return RED/GREEN/BLUE/UNKNOWN. Do not use color to establish CAN identity.
- [ ] **Verify and record.** Test the rule on calibration samples at the selected conditions. Log expected/predicted color, raw RGBC and settings. Save thresholds and limitations; report color performance separately from CAN/NOT-CAN accuracy.

## Check yourself

- Why don't RGBC counts directly tell you an object's named color?
- Why might the same can appear different when the light changes?
- When should color classification return UNKNOWN?

## Done when

- [ ] The controlled lighting choice, sensor alignment and experimentally supported color rule are documented and demonstrated on calibration objects. The formal independent test remains in Lab 13.

<details>
<summary>Go deeper (optional)</summary>

Compare ratios R/C, G/C and B/C with raw channel counts under changing illumination. Which representation is more repeatable in your own data?

</details>

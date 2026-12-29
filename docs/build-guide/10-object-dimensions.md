# Lab 10 — Measure object dimensions

**Time:** 3–5 blocks · **Prerequisite:** Lab 08 depth gate and Lab 09 · **Goal:** estimate width and height in physical units from the 8×8 depth grid.

[Previous: identify color](09-classify-color.md) · [Learning path](README.md) · [Next: cylinder geometry](11-cylinder-geometry.md)

## Why this matters

A depth zone is not a centimeter. The object covers a different number of zones as its distance changes. You need a calibrated conversion from sensor geometry to real dimensions.

## Gear

Validated stationary rig, ruler/calipers or known-size targets, matte reference targets, real cans and easy/tricky calibration negatives.

## Learn

- [ ] [PRD v2 §3.2–3.3](../PRD_v2.md) · zone conversion and resolution gate.
- [ ] [PRD v1 §4.3 and Appendix A](../PRD_v1.md) · spatial representation and geometry.
- [ ] [VL53L5CX datasheet, p. 4](https://www.st.com/resource/en/datasheet/vl53l5cx.pdf#page=4) · detection field of view and its conditions.

## Do

- [ ] **Find the foreground.** Plot or print a labeled 8×8 distance grid. Compare a target with the background and use measured depth/validity to separate them; a valid zone alone is not proof it belongs to the object. Mark zones on target, boundaries, clipped objects and ambiguous returns.
- [ ] **Convert zones to length.** Measure true distance, width and height with a ruler. Determine an approximate angular extent for the object-spanning zones from the sensor geometry; for a centered planar reference, start with width ≈ 2 × distance × tan(half angular span). Use the vertical span for height. Label this an approximation; validate it against known-size objects at the selected working distances and document edge-zone, target shape and perspective error. Avoid treating zone index as a physical coordinate without conversion.
- [ ] **Check resolution.** From real can measurements at near/far distances, count the number of reliable zones on each object's width and height. Record when resolution, clipping or foreground ambiguity makes width/height unreliable. Do not rely on two or three samples for meaningful curvature.
- [ ] **Select initial dimensions.** Compare estimated versus measured size for real calibration cans and negatives (easy and tricky). Establish candidate width/height ranges and reliability criteria from measured data; keep diagnostic props separate from calibration/acceptance.

## Check yourself

- Why might a can fill fewer zones when moved farther away?
- Why is a single valid range zone not enough to measure width?
- When should a width estimate be unavailable instead of guessed?

## Done when

- [ ] There is a reproducible, calibrated width/height conversion with ground-truth comparisons, error/resolution limits, and an evidence-based decision about where each estimate is trustworthy. If dimensions are not supported by the sensor under the planned conditions, stop and revise the sensing plan before classification.

<details>
<summary>Go deeper (optional)</summary>

Sketch the rays from two object boundary zones. Explain how angular extent and depth can approximate the physical span; note when that model breaks down.

</details>

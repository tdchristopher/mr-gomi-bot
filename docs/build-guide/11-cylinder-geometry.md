# Lab 11 — Investigate can geometry

**Time:** 3–5 blocks · **Prerequisite:** Lab 10 · **Goal:** decide which shape features can actually distinguish cans using the available measurements.

[Previous: object dimensions](10-object-dimensions.md) · [Learning path](README.md) · [Next: perception classifier](12-perception-classifier.md)

## Why this matters

A cylinder is closer to the sensor at its center than at its visible sides. That depth pattern may help identify a can, but jars and bottles can look similar and the 8×8 sensor may not resolve the detail.

## Gear

Validated depth rig and previously collected quality measurements; real calibration cans, bottles, cups, jars and easy negatives. Do not open the held-out test set.

## Learn

- [ ] [PRD v1 §3.1–3.3 and Appendix A](../PRD_v1.md) · candidate geometric signature and finite differences.
- [ ] [PRD v2 §3.1–3.3 and §4](../PRD_v2.md) · reflectance, zone resolution and reliable evidence.

## Do

- [ ] **Visualize a depth profile.** For each real calibration object, extract a row through its body from foreground zones only. Plot valid depth samples against calibrated lateral position (or clearly label zone index). Record gaps and the count of usable samples.
- [ ] **Investigate differences.** For a toy profile of equally spaced samples, such as 12, 10, 9, 10, 12, compute consecutive depth changes and changes of those changes. Explain why these approximate slope/curvature only under suitable sampling geometry. For physical measurements use the actual calibrated coordinate spacing, or label a zone-index feature as such. Do not interpolate missing readings merely to make a curve look smooth.
- [ ] **Compare shape evidence.** Investigate a second difference/curvature-related indicator and, if supported, the width profile w(y) across heights. Check repeatability, separation between cans and easy/tricky negatives, and whether the feature fails the prior reflectance/resolution gate. Curvature alone cannot prove CAN identity.
- [ ] **Decide the signature.** Record supported versus unsupported features and calibration ranges. The existing PRD requires WidthMatch, HeightMatch and CylinderMatch; if curvature is unreliable, investigate alternative reliable cylinder evidence. If no reliable required cylinder criterion is possible, record a blocker and request a PRD decision/change before removing or relaxing that requirement. A candidate-only feature must not silently become a required criterion.

## Check yourself

- Why can a cup or jar resemble a cylinder without being a can?
- Why does noise become especially problematic when calculating second differences?
- What is the difference between a candidate feature and a required classifier condition?

## Done when

- [ ] Each investigated feature has measured evidence, a reliability decision and a rationale. Required criteria are supported or a blocking decision is explicitly recorded. Do not proceed with a classifier that silently changes its requirements.

<details>
<summary>Go deeper (optional)</summary>

Compare a simple silhouette/width model with a curvature-based model on the same calibration dataset. Which information is actually measurable with 8×8 zones?

</details>

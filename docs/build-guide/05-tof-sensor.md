# Lab 05 — Read depth

**Time:** 2–3 blocks · **Prerequisite:** Lab 04 · **Goal:** obtain valid 8×8 time-of-flight sensor measurements, without classifying objects yet.

[Previous: color sensor](04-color-sensor.md) · [Learning path](README.md) · [Next: integrate sensors](06-integrate-sensors.md)

## Why this matters

The depth grid is the robot's spatial input. Its quality must be proven before using it to calculate object dimensions or curvature.

## Gear

The same ESP32, VL53L5CX breakout, breadboard/wires, multimeter, matte target and ruler or tape measure.

## Learn

- [ ] [ST VL53L5CX datasheet](https://www.st.com/resource/en/datasheet/vl53l5cx.pdf) · [field of view, p. 4](https://www.st.com/resource/en/datasheet/vl53l5cx.pdf#page=4), [I²C interface, p. 12](https://www.st.com/resource/en/datasheet/vl53l5cx.pdf#page=12).
- [ ] [SparkFun VL53L5CX Arduino library](https://github.com/sparkfun/SparkFun_VL53L5CX_Arduino_Library) and [8×8 example](https://github.com/sparkfun/SparkFun_VL53L5CX_Arduino_Library/blob/main/examples/Example4_MaxOutput/Example4_MaxOutput.ino) · candidate library; confirm support for the actual breakout.

## Do

- [ ] **Wire one sensor only.** Power off and disconnect the color sensor. Connect the verified VL53L5CX module to its planned bus, according to board-specific supply, ground, SDA/SCL and enable/reset requirements; inspect power and pull-ups. Run the scanner; expect 0x29 in 7-bit notation (0x52 in the manufacturer's 8-bit write-byte notation).
- [ ] **Read the grid.** Run a verified library example configured for 8×8 zones. Wait for initialization and fresh ranging data. Print the 64 distances with zone layout; record output units and orientation. Check the library's result fields for target validity, range sigma and returned signal strength and make them available to the log for subsequent PRD experiments.
- [ ] **Verify motion of the signal.** Hold a matte target at a measured distance; move it closer and farther within the validated range. Compare the central valid zones to the known distances and log failures/invalid zones, not just successful readings.

## Check yourself

- What is an 8×8 depth grid actually measuring?
- Why is an invalid zone not evidence that an object is absent?
- Why do 0x52 and 0x29 refer to the same I²C device in different address conventions?

## Done when

- [ ] Fresh 64-zone data is logged, with validity/quality fields accessible, and valid distance readings respond to changing target distance. The formal shiny-can experiment remains a Phase 1 activity under [PRD v2 §3.1](../PRD_v2.md#31-tof-vs-specular-metal-test-new-precedes-all-geometry-work).

<details>
<summary>Go deeper (optional)</summary>

Investigate the difference between the sensor's detection field of view and a single zone's footprint; save a question for the later geometry lab.

</details>

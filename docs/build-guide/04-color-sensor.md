# Lab 04 — Read color

**Time:** 1–2 blocks · **Prerequisite:** Lab 03 · **Goal:** obtain fresh red, green, blue and clear (RGBC) measurements.

[Previous: ESP32 bring-up](03-esp32-bring-up.md) · [Learning path](README.md) · [Next: ToF sensor](05-tof-sensor.md)

## Why this matters

Raw color readings are the input to color classification. First prove that the measurements are real and repeatable; do not invent classification thresholds.

## Gear

The same ESP32, actual TCS34725 breakout, breadboard/wires, verified power/logic configuration, controlled light source and colored objects.

## Learn

- [ ] [TCS3472 datasheet](https://look.ams-osram.com/m/7ec5bcc3e40679be/original/TCS3472-DS000390.pdf) · electrical characteristics, integration time and RGBC data; [default address, PDF page 35](https://look.ams-osram.com/m/7ec5bcc3e40679be/original/TCS3472-DS000390.pdf#page=35).
- [ ] [Arduino-ESP32 I²C guide](https://docs.espressif.com/projects/arduino-esp32/en/latest/libraries/i2c.html) · bus initialization and addresses.
- [ ] [Adafruit TCS34725 library](https://github.com/adafruit/Adafruit_TCS34725) · candidate library; confirm support for the actual breakout.

## Do

- [ ] **Wire one sensor only.** Power off. Using the Lab 01 wiring plan, connect documented supply and ground, SDA and SCL to the selected bus GPIOs; verify pull-ups/voltage levels against the breakout schematic. Check continuity and absence of shorts before restoring power.
- [ ] **Detect.** Initialize the selected I²C bus with the recorded pins and a compatible speed. Run a scanner on that bus. The expected 7-bit address is 0x29. Stop if absent or if initialization fails; check wiring, power, pull-ups and log the failure rather than proceeding.
- [ ] **Read.** Install the approved library and run its raw color example (for Adafruit, initialize with the address and correct TwoWire pointer, then read R/G/B/C). At fixed distance and lighting, record fresh readings for a red, green and blue object. Save the raw counts, settings, distance and serial log. Do not tune or declare color accuracy yet.

## Check yourself

- What is the difference between a returned RGBC count and a color category?
- What changes when ambient lighting or integration time changes?
- Is 0x29 a pin number, voltage, or device address?

## Done when

- [ ] Initialization works and fresh, plausible RGBC results change when the object changes. Record a known-good example and any errors; keep threshold development in Phase 1.

<details>
<summary>Go deeper (optional)</summary>

[Learn Embedded Systems: communication](https://github.com/erinjense/Learn-Embedded-Systems/blob/master/docs/phase-2-core/06-communication.md). Explain what SDA, SCL and an acknowledge represent.

</details>

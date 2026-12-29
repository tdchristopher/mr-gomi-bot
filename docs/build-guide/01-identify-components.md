# Lab 01 — Know your hardware

**Time:** 1–2 blocks · **Prerequisite:** none · **Goal:** know what each part needs before connecting it.

[Learning path](README.md) · [Next: LED circuit](02-led-circuit.md)

## Why this matters

A wire that physically fits may connect to the wrong pin or voltage. Reading the actual module documentation prevents a hardware problem from looking like a firmware bug.

## You will be able to

Identify components, interpret recommended limits, and make a simple wiring plan.

## Gear

ESP32 development board (one), both sensor breakouts, RGB/white LEDs, resistor assortment, breadboard, jumpers, a multimeter and a suitable data/power cable. Use the [BOM](../../hardware/BOM.md). If a part is missing, record the blocker before proceeding.

## Learn

- [ ] [Learn Embedded Systems: electronics](https://github.com/erinjense/Learn-Embedded-Systems/blob/master/docs/phase-1-foundations/01-electronics.md) · Read the datasheet and logic-level sections.
- [ ] [Multimeter basics](https://learn.sparkfun.com/tutorials/how-to-use-a-multimeter) · Review voltage, resistance and continuity.
- [ ] [Mr. Gomi Bot datasheet index](../../hardware/datasheets/README.md) · Open the exact board/module and LED documents.

## Do

- [ ] **Identify.** Photograph/read the markings and record manufacturer, exact SKU, board revision and cable connector. Confirm the original ESP32 variant/board exposes two usable I²C controllers; do not buy a second ESP32.
- [ ] **Look up.** For each board, record actual power input, logic levels, pinout, recommended current/operating limits, and document name/revision/page in the [bench record](../../tests/phase-0-electronics.md). Inspect both breakout schematics for pull-ups, regulators and level shifting. Distinguish the bare chip from the module; if the exact breakout documents are unavailable, stop before wiring it.
- [ ] **Plan.** Sketch power/ground, one current-limited branch per LED channel, and two independent SDA/SCL pairs. Reserve actual GPIOs only after checking the chosen board pinout, boot/flash restrictions and drive capability. Leave the circuit unpowered until the next lab.

## Check yourself

- Why isn't the absolute maximum rating a normal operating target?
- Why could a breakout powered by 5 V still have 3.3 V logic, or not?
- Where are the pinout and GPIO current specifications in my documentation?

## Done when

- [ ] Exact parts, compatible voltage ranges, pinout and datasheet references are recorded; the wiring plan has no guessed connections. HW-03 and HW-04 evidence is started, not yet marked passed.

<details>
<summary>Go deeper (optional)</summary>

[Reading schematics](https://learn.sparkfun.com/tutorials/how-to-read-a-schematic). Trace the regulator, ground and I²C pull-ups on your actual development board/breakout schematics.

</details>

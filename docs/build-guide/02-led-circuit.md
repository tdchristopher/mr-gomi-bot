# Lab 02 — Light an LED

**Time:** 2–3 blocks · **Prerequisite:** Lab 01 · **Goal:** calculate and measure the current in each LED circuit.

[Previous: know your hardware](01-identify-components.md) · [Learning path](README.md) · [Next: ESP32 bring-up](03-esp32-bring-up.md)

## Why this matters

The robot's LEDs are its status interface. A correctly sized resistor protects the LED and controller and teaches you to connect a physical circuit to a mathematical model.

## Gear

Provisional Kingbright WP154A4SUREQBFZGC RGB LED, documented white LED, resistor assortment, breadboard, multimeter and verified low-voltage supply with suitable current limiting. A documented 3.3 V output rail on the same ESP32 board may be used only after verifying its voltage, available current and appropriate current protection; this is not a GPIO. If the supply or part specifications are unverified, do not energize the circuit.

## Learn

- [ ] [Ohm's law](https://learn.sparkfun.com/tutorials/voltage-current-resistance-and-ohms-law).
- [ ] [Kingbright pinout, page 1](https://www.kingbrightusa.com/images/catalog/spec/wp154a4sureqbfzgc.pdf#page=1) and [forward voltage, page 2](https://www.kingbrightusa.com/images/catalog/spec/wp154a4sureqbfzgc.pdf#page=2). Use the [current-voltage curves, pages 3–4](https://www.kingbrightusa.com/images/catalog/spec/wp154a4sureqbfzgc.pdf#page=3) to choose a low target current, not automatically 20 mA.
- [ ] [HW-01 requirements](../../hardware/phase-0-electronics.md#hw-01--led-circuit).

## Do

- [ ] **Calculate red first.** Confirm the actual part/pinout. Choose a low safe target current and estimate forward voltage at that current from the manufacturer's data. Calculate R = (V_drive − V_F) / I_target and P = I²R. Check worst-case current and power against the LED, GPIO/driver and supply specifications; choose a standard resistor and record the planned and actual resistance.
- [ ] **Build red only.** With supply off, connect the common cathode (pin 2 for the provisional part) to ground, red anode (pin 1) through its resistor to the verified drive supply, leaving green and blue disconnected. Confirm continuity and absence of shorts. Power on, confirm the actual drive voltage, and observe the LED. Measure the LED voltage and resistor voltage in parallel; calculate current from measured resistor voltage / measured resistance. Do not place a current-mode multimeter directly across a supply.
- [ ] **Repeat safely.** Power off between wiring changes. Repeat calculations and measurements for blue (pin 3), green (pin 4) and the selected white LED. Each channel needs its own resistor. If 3.3 V leaves insufficient headroom, use a lower validated target current or stop to design a suitable current-limited driver; never substitute a wire for a resistor. GPIO-driven states are verified after Lab 03.

Record four channel results in the [bench record](../../tests/phase-0-electronics.md#hw-01--led-results).

## Check yourself

- For a hypothetical red LED dropping 2 V from a 3.3 V source at 10 mA, what resistance and power follow from Ohm's law?
- Why must each color have its own resistor?
- Why might blue or green be dim on a 3.3 V supply even with a correctly calculated resistor?

## Done when

- [ ] Red, green, blue and white individually have measured safe currents and usable brightness, or blocked channels are documented and worked through before passing. HW-01 is finalized after GPIO-driven states are checked in Lab 07.

<details>
<summary>Go deeper (optional)</summary>

[Resistor theory](https://learn.sparkfun.com/tutorials/resistors). Explain the difference between a predicted value and a physical measurement.

</details>

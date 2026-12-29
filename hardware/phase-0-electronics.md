# Phase 0 — Electronics & Hardware Validation

**Goal:** Prove that the electronics work reliably before developing the perception algorithm. This is the practical lab for [Learn Embedded Systems — Electronics Foundations](https://github.com/erinjense/Learn-Embedded-Systems/blob/master/docs/phase-1-foundations/01-electronics.md).

**Status:** Requirements defined; bench validation pending.

## Requirements

| ID | Requirement | Why |
|---|---|---|
| HW-01 | Calculate, build and measure an independently current-limited circuit for every RGB channel and the white LED. | Protect the LEDs and ESP32 GPIOs; demonstrate readable status output. |
| HW-02 | Validate the I²C topology, pull-ups, addresses and communication for each sensor alone and both sensors together. | Prevent electrical and address conflicts before relying on sensor readings. |
| HW-03 | Verify board/module supply and logic-voltage compatibility, pinouts, current limits and power budget before wiring. | Avoid overheating, incorrect connections and unstable operation. |
| HW-04 | Trace hardware decisions to the exact manufacturer datasheet and board schematic. Record actual measurements with a multimeter. | Replace assumptions with reproducible engineering evidence. |

## HW-01 — LED circuit

**Question:** Why use a particular resistor value?

Provisional RGB part: Kingbright WP154A4SUREQBFZGC, 5 mm common-cathode RGB LED. [Pinout, page 1](https://www.kingbrightusa.com/images/catalog/spec/wp154a4sureqbfzgc.pdf#page=1) confirms pin 2 is the common cathode, 1 is red, 3 is blue and 4 is green. Verify the actual delivered part before connecting it.

[Page 2](https://www.kingbrightusa.com/images/catalog/spec/wp154a4sureqbfzgc.pdf#page=2) lists typical and maximum forward voltages at a **20 mA test current**; this is a characterization condition, not a required operating current.

| Channel | Typical forward voltage | Maximum forward voltage |
|---|---:|---:|
| Red | 1.9 V | 2.5 V |
| Green | 3.3 V | 4.1 V |
| Blue | 3.3 V | 4.0 V |

1. Pick a provisional low target current that provides visible indication within the actual LED, GPIO/driver and board limits. Consult the current-versus-voltage curves on [pages 3–4](https://www.kingbrightusa.com/images/catalog/spec/wp154a4sureqbfzgc.pdf#page=3) at that current.
2. Calculate one resistor for each RGB channel and one for the white LED: R = (V_drive − V_F) / I_target. Estimate resistor power P = I²R and select a suitably rated standard resistor, checking worst-case current at maximum drive voltage and minimum credible forward voltage.
3. A 3.3 V GPIO has limited headroom for green/blue. **Do not select a zero/negative resistor or connect an LED directly to GPIO.** If the target current/brightness cannot be met safely, lower the target or use a suitable current-limited driver circuit with a compatible supply and 3.3 V control. Confirm the design before energizing it.
4. With power off, check continuity/resistor values. Energize using a suitable low-voltage, current-limited setup; measure the LED voltage and resistor drop, and calculate actual current from measured resistor drop divided by measured resistance.
5. Verify RED, GREEN, BLUE and white outputs individually and all combinations needed by the LED state machine. Confirm current, GPIO and total supply limits are respected. Update the BOM with the final values.

The earlier 220–330 Ω values are only starting candidates, not fixed requirements. White LED part number remains TBD.

## HW-02 — I²C communication

**Question:** What holds SDA and SCL HIGH, and how will the ESP32 distinguish two sensors?

- Check each actual breakout schematic for pull-ups and their voltage rail. If pull-ups share one bus, compute their parallel equivalent separately for SDA and SCL. Do not add resistors blindly.
- Choose bus speed and pull-ups using the board, sensor and controller specifications; document the selections and verify operation. If an oscilloscope or logic analyzer is available, additionally check signal rise time and acknowledge behavior.
- Both sensors use **0x29 as the default 7-bit I²C address**. ST lists the VL53L5CX as 0x52 in 8-bit write-address notation (the address shifted left one bit); [ST datasheet, p. 12](https://www.st.com/resource/en/datasheet/vl53l5cx.pdf#page=12). The TCS34725 uses 0x29; [ams datasheet, PDF p. 35](https://look.ams-osram.com/m/7ec5bcc3e40679be/original/TCS3472-DS000390.pdf#page=35).
- **Recommended provisional topology:** one sensor per ESP32 I²C controller, provided the selected ESP32 board/variant and firmware libraries expose two usable controllers. The original ESP32 family supports two; see [Espressif I²C documentation](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-reference/peripherals/i2c.html).
- If the chosen board/library cannot use two controllers, isolate the sensors with a compatible bus multiplexer or validate an isolated VL53L5CX address-change/initialization sequence before enabling both sensors. See [ST ULD guide, section 2.3](https://www.st.com/resource/en/user_manual/um2884-a-guide-to-using-the-vl53l5cx-multizone-timeofflight-ranging-sensor-with-wide-field-of-view-ultra-lite-driver-uld-stmicroelectronics.pdf#page=4). Merely disabling VL53L5CX does not isolate the TCS34725 while changing the ToF sensor's address.

Test each device alone, then initialize and read both together over the selected topology. Verify independent valid transactions, no address contention, and repeat after a power cycle. Log timeouts/communication faults; do not use stale or missing required sensor data as valid classification evidence (return UNKNOWN for affected required evidence).

## HW-03 — Power and logic compatibility

**Question:** Can these components safely communicate at 3.3 V?

Before connecting a device, record its exact SKU, pinout, permitted supply voltage, logic input/output levels, allowable current and required supporting circuitry. Distinguish VIN from the SDA/SCL logic voltage. Use a compatible 3.3 V breakout or appropriate bidirectional level translation if required; never drive a 3.3 V ESP32 input with 5 V logic without approved translation.

- Draw a simple schematic including power, common ground, sensor buses, LED resistors and GPIO/driver connections.
- Check continuity with power removed; check for supply-to-ground shorts.
- Measure voltage at each powered board, including while LEDs and sensors operate. Verify operation remains within recommended limits.
- Calculate worst-case total load against the chosen board/regulator/USB supply capability and verify individual and aggregate GPIO/driver current limits. Do not use absolute maximum ratings as normal operating targets.

## HW-04 — Datasheet literacy

**Question:** Can we justify each electrical decision using the exact part's documentation?

Use the [manufacturer index](datasheets/README.md) and the actual board-specific schematic. Find the pinout, recommended operating conditions, electrical characteristics, current limits, absolute maximum ratings and relevant timing diagrams. For each hardware choice, record the document name/revision/page, chosen value, calculation or rationale, and measurement.

## Definition of done

Complete the [Phase 0 bench checklist](../tests/phase-0-electronics.md). All four requirement groups must pass with recorded evidence before the Phase 1 integrated perception prototype is considered electrically ready. No physical testing is claimed by this document. The Phase 1 CAN/NOT-CAN acceptance metric and scope remain unchanged.

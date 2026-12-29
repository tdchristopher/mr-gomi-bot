# Lab 06 — Put the sensors together

**Time:** 2–3 blocks · **Prerequisite:** Labs 04–05 · **Goal:** operate both sensors simultaneously on one ESP32 without I²C address conflicts.

[Previous: ToF sensor](05-tof-sensor.md) · [Learning path](README.md) · [Next: electronics gate](07-electronics-validation.md)

## Why this matters

Both sensors use the same default 7-bit address, 0x29. Separate independent buses let both retain that address. This lab teaches sensor integration without investing in another microcontroller.

```text
              ONE ESP32
            /           \
      I2C bus 0       I2C bus 1
        0x29            0x29
        TCS34725        VL53L5CX
         color           depth
```

## Gear

One selected ESP32, both verified breakout boards, breadboard/jumpers, multimeter, verified GPIO assignments and pull-up configuration for each bus.

## Learn

- [ ] [HW-02 requirements and conflict resolution](../../hardware/phase-0-electronics.md).
- [ ] [Espressif controller documentation](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-reference/peripherals/i2c.html); [Arduino-ESP32 bus API](https://docs.espressif.com/projects/arduino-esp32/en/latest/libraries/i2c.html).
- [ ] Confirm the installed library API accepts a bus instance: [Adafruit TCS34725 header](https://github.com/adafruit/Adafruit_TCS34725/blob/master/Adafruit_TCS34725.h) `begin(address, TwoWire*)`; [SparkFun VL53L5CX header](https://github.com/sparkfun/SparkFun_VL53L5CX_Arduino_Library/blob/main/src/SparkFun_VL53L5CX_Library.h) `begin(address, TwoWire&)`. Confirm against your installed versions.

## Do

- [ ] **Plan the two buses.** Assign one independent SDA/SCL pair and I²C controller for each sensor using the exact board pinout. Record bus clock, pull-up rail and equivalent resistance per line. Ensure neither bus is electrically tied to the other's SDA/SCL. If the board/library cannot support independent controllers, stop and revisit the [Phase 0 alternatives](../../hardware/phase-0-electronics.md); do not add a second ESP32.
- [ ] **Connect and detect.** With power off, connect both sensors with a common ground and verified individual bus/power connections. Check continuity and shorts, then restore power. Scan both buses separately: expect 0x29 on **each**.
- [ ] **Integrate.** Initialize both bus objects explicitly using the documented pins and compatible frequencies. Pass the correct bus to each library; read new RGBC and ToF data, tag readings with source and timestamp, and record errors. Verify changing the target changes the intended sensor's readings. Take a short combined serial log.
- [ ] **Test restart and fault handling.** Cool-start/power-cycle and verify both sensors initialize. Simulate a missing/invalid reading in firmware (or safely disconnect one while powered off and restart). Log the error; missing required evidence must be UNKNOWN, never stale valid data. Restore the normal setup and verify operation.

## Check yourself

- How can two devices with the same address work without changing either address?
- Why isn't sharing a ground the same thing as joining both I²C buses?
- What happens if a sensor stops returning fresh data?

## Done when

- [ ] Both sensors operate on the single ESP32, each produces fresh data independently, the setup restarts, and failures are reported rather than hidden. Record evidence in [HW-02 results](../../tests/phase-0-electronics.md).

<details>
<summary>Go deeper (optional)</summary>

Brainstorm whether using a bus multiplexer or changing the ToF address would make sense on a future board with one available controller. Compare the startup and failure-recovery complexity.

</details>

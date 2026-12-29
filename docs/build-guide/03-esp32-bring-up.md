# Lab 03 — Bring up the ESP32

**Time:** 1–2 blocks · **Prerequisite:** Labs 01–02 · **Goal:** upload a known-good program to the one ESP32 and see serial output.

[Previous: LED circuit](02-led-circuit.md) · [Learning path](README.md) · [Next: color sensor](04-color-sensor.md)

## Why this matters

Prove that the toolchain, USB cable and controller work before adding sensor wiring. That gives you a known-good state to return to when debugging.

## Gear

One verified ESP32 development board, matching USB data cable, and computer. Disconnect external circuits for initial board programming (with power off).

## Learn

- [ ] [Espressif Arduino-ESP32 installation](https://docs.espressif.com/projects/arduino-esp32/en/latest/installing.html). Arduino IDE is the initial learning tool suggested by PRD v1, pending actual board/toolchain confirmation.
- [ ] [Your exact board documentation](../../hardware/datasheets/README.md) · pinout, USB connector, boot/reset and power.

## Do

- [ ] **Install.** Install Arduino IDE and the Espressif board package per the official instructions. Select your exact board and detected port; record IDE, ESP32 core and board configuration versions.
- [ ] **Upload.** With no external hardware attached, upload this original minimal serial sketch and open Serial Monitor at 115200 baud.

```cpp
void setup() {
  Serial.begin(115200);
}

void loop() {
  Serial.println("MR_GOMI_ALIVE");
  delay(1000);
}
```

- [ ] **Verify.** Observe at least several consecutive lines, reset the board and verify they return. The delay is only for this isolated bring-up sketch; do not use blocking delays in the integrated LED state machine. Save the working sketch and a serial log with the board settings.
- [ ] **Output checkpoint.** With power removed, connect one validated LED branch to a GPIO selected from the actual board pinout (only if the measured current, drive voltage and combined load are suitable). Use digital output to alternate its on/off states, re-measure actual current, and record the safe GPIO/driver design. If a driver is needed but unavailable, record it as a blocker rather than connecting directly.

## Check yourself

- What does Serial Monitor prove, and what does it not prove?
- How would a power-only USB cable differ from a data cable?
- Why do we test one known-good output before connecting two sensors?

## Done when

- [ ] The board uploads, emits serial output and restarts predictably. Save evidence. Record GPIO test results or resolve the output blocker before the integrated electronics gate.

<details>
<summary>Go deeper (optional)</summary>

[Learn Embedded Systems: toolchain and build](https://github.com/erinjense/Learn-Embedded-Systems/blob/master/docs/phase-2-core/07-toolchain-and-build.md). Identify what compilation, linking and flashing do.

</details>

# Phase 0 — Bench validation checklist

Record actual observations, not expected results. **Current status: not run.** Requirements: [HW-01 through HW-04](../hardware/phase-0-electronics.md).

## Equipment and configuration

| Field | Actual value |
|---|---|
| Date, tester, firmware revision | |
| ESP32 board/module SKU | |
| VL53L5CX breakout SKU | |
| TCS34725 breakout SKU | |
| RGB LED | Kingbright WP154A4SUREQBFZGC (provisional; confirm delivered part) |
| White LED SKU | |
| Supply / multimeter | |
| Schematic / wiring revision | |

## HW-01 — LED results

| Channel | Target I (mA) | Calculated R (Ω) | Installed R (Ω) | Measured LED V | Measured resistor V | Actual I (mA) | Pass/fail |
|---|---:|---:|---:|---:|---:|---:|---|
| Red | | | | | | | |
| Green | | | | | | | |
| Blue | | | | | | | |
| White | | | | | | | |

- [ ] Calculations use actual part specifications and check power rating, GPIO/driver limits and worst-case current.
- [ ] All required visible LED states work without exceeding any recommended limit or destabilizing the board.

## HW-02 — I²C results

| Check | Expected | Observed | Pass/fail |
|---|---|---|---|
| Address convention | Both devices default to 7-bit 0x29; topology prevents collision | | |
| TCS34725 alone | Initialization and fresh RGBC readings | | |
| VL53L5CX alone | Initialization and fresh depth/status readings | | |
| Both operating | Independent reads; no address contention or timeouts | | |
| Power cycle | Both reinitialize correctly | | |
| Invalid or missing reading | Fault logged; stale/missing required evidence not used | | |

Record selected bus topology, pin assignments, clock speed, per-line pull-up values/effective resistance and pull-up voltage. For the fault test use a controlled simulated failure or change connections only while power is removed.

## HW-03 — Power and logic

| Component | Allowed supply / logic range, source page | Actual measured supply / verified logic | Pass/fail |
|---|---|---|---|
| ESP32 board | | | |
| TCS34725 breakout | | | |
| VL53L5CX breakout | | | |
| RGB/white LED circuit | | | |

- [ ] Pinout, shared ground and power-off continuity verified against schematic.
- [ ] Power budget and individual/aggregate GPIO or driver current limits documented.
- [ ] Rails remain in range during combined operation; no unexpected resets or overheating.

## HW-04 — Traceability

| Decision | Manufacturer document / revision / page | Calculation or rationale | Measurement / evidence |
|---|---|---|---|
| LED current/resistors | | | |
| Bus address/topology | | | |
| Bus pull-ups and speed | | | |
| Supply/logic and GPIO limits | | | |

## Gate

- [ ] HW-01 passed
- [ ] HW-02 passed
- [ ] HW-03 passed
- [ ] HW-04 passed

**Outcome:** Pending. Record deviations and unresolved faults before proceeding with integrated Phase 1 perception work.

# Firmware

Target: ESP32. No firmware implementation is checked in yet; the board SKU and build toolchain remain to be confirmed.

Initial bring-up sequence: identify the board, validate LED circuits and power/logic compatibility, validate each sensor independently, then integrate the I²C topology. Both sensors default to 7-bit address 0x29, so verify collision-free communication before classification. Complete [Phase 0](../hardware/phase-0-electronics.md), then implement classification, LED output and measurement logging. See the [requirements](../docs/PRD_v2.md) and [hardware datasheets](../hardware/datasheets/README.md).

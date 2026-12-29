# Firmware

Target: ESP32. No firmware implementation is checked in yet; the board SKU and build toolchain remain to be confirmed.

Initial bring-up sequence: identify the board, validate each sensor independently, integrate the I²C bus, then implement classification, LED output and measurement logging. See the [requirements](../docs/PRD_v2.md) and [hardware datasheets](../hardware/datasheets/README.md).

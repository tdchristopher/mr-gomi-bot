# Manufacturer datasheets

Official documents, checked December 28, 2026. Module/breakout and accessory part numbers are not yet finalized; do not treat chip-level pinouts as breakout or development-board pinouts.

| Component | Official manufacturer document | Status |
|---|---|---|
| ST VL53L5CX | [DS13754 Rev 13, PDF](https://www.st.com/resource/en/datasheet/vl53l5cx.pdf) | Sensor identified; breakout SKU TBD |
| ams OSRAM TCS34725 | [TCS3472 DS000390 v1-04, PDF](https://look.ams-osram.com/m/7ec5bcc3e40679be/original/TCS3472-DS000390.pdf) | Sensor identified; breakout SKU TBD |
| Espressif ESP32-WROOM-32 | [v3.8, PDF](https://documentation.espressif.com/esp32-wroom-32_datasheet_en.pdf) | Module reference; actual variant TBD |
| Espressif ESP32-WROOM-32E/32UE | [v2.1, PDF](https://documentation.espressif.com/esp32-wroom-32e_esp32-wroom-32ue_datasheet_en.pdf) | Alternative module reference |
| ESP32 development board | [Espressif DevKitC V4 board guide](https://docs.espressif.com/projects/esp-idf/en/v4.4.1/esp32/hw-reference/esp32/get-started-devkitc.html) | Reference only; confirm actual board and USB connector |
| Kingbright WP154A4SUREQBFZGC (5 mm common-cathode RGB LED) | [V.11A, PDF](https://www.kingbrightusa.com/images/catalog/spec/wp154a4sureqbfzgc.pdf) · [forward voltage, p. 2](https://www.kingbrightusa.com/images/catalog/spec/wp154a4sureqbfzgc.pdf#page=2) | Provisional part selected; confirm delivered SKU and validate circuit |
| White LED | — | Manufacturer and part number TBD |
| LED current-limiting resistors | — | Resistance calculated per channel; series, tolerance and power rating TBD |
| Breadboard and jumpers | — | Manufacturer and part numbers TBD |
| USB data/power cable | — | Connector type and manufacturer TBD |

## Communication references

- [ST VL53L5CX I²C configuration / 8-bit address, p. 12](https://www.st.com/resource/en/datasheet/vl53l5cx.pdf#page=12)
- [ams TCS34725 7-bit address, PDF p. 35](https://look.ams-osram.com/m/7ec5bcc3e40679be/original/TCS3472-DS000390.pdf#page=35)
- [Espressif I²C controller and pull-up documentation](https://docs.espressif.com/projects/esp-idf/en/stable/esp32/api-reference/peripherals/i2c.html)

## Download PDFs locally

From the repository root on Linux/macOS or Git Bash:

```sh
bash hardware/datasheets/download.sh
```

This downloads official manufacturer PDFs into `hardware/datasheets/pdf/`. That folder is ignored by Git because the manufacturers retain copyright; their original PDFs are not mirrored in this public repository. The links above are the source of truth. Before wiring, record the exact part/board model, confirm the matching datasheet and revision, and consult the board-specific schematic or pinout.

## Verified download snapshot

The five PDFs were downloaded and checked for their PDF format, document identity and page count. `SHA256SUMS` records the downloaded snapshot for reproducibility; manufacturer-hosted files may subsequently change. To verify an identical snapshot, from this directory run `sha256sum -c SHA256SUMS`.

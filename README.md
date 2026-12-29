# Mr. Gomi Bot

Embedded robotics project for the RSSC Clean the Room contest. The Phase 1 milestone is a stationary ESP32 perception prototype that detects soda cans and classifies their color.

[Build guide](docs/build-guide/README.md) · [Requirements](docs/PRD_v2.md) · [Architecture](docs/architecture.md) · [Hardware](hardware/BOM.md) · [Datasheets](hardware/datasheets/README.md)

## Overview

- **Controller:** ESP32
- **Perception:** VL53L5CX depth sensor and TCS34725 color sensor
- **Output:** CAN / NOT CAN / UNKNOWN, color, and LED status
- **MVP acceptance goal:** ≥70% classification accuracy on an independent, balanced test set

## Development Setup

Clone the repository and retrieve the manufacturer datasheets:

```bash
git clone https://github.com/tdchristopher/mr-gomi-bot.git
cd mr-gomi-bot
bash hardware/datasheets/download.sh
```

Start with the [step-by-step build guide](docs/build-guide/README.md) and the [Phase 0 requirements](hardware/phase-0-electronics.md). The firmware toolchain and exact development board are not yet finalized.

## Repository Layout

| Directory | Purpose |
|---|---|
| [`docs/`](docs/) | [Requirements](docs/PRD_v2.md), [architecture](docs/architecture.md), and [open decisions](docs/decisions.md) |
| [`hardware/`](hardware/) | [Bill of materials](hardware/BOM.md), [datasheets](hardware/datasheets/README.md), and [electronics validation](hardware/phase-0-electronics.md) |
| [`firmware/`](firmware/) | ESP32 firmware and bring-up |
| [`tests/`](tests/) | Validation and acceptance testing |

## Status

Design / prototype planning. See the [open decisions](docs/decisions.md) for the next validation gates.

## License

[MIT](LICENSE)

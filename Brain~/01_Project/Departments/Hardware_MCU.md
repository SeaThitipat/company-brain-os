# Department: Hardware & MCU (`Hardware_MCU`)

> Governed by `00_Company_Rules/Playbooks/HARDWARE_MCU_PLAYBOOK.md`.

## 1. Target Hardware
- **Board / MCU:** `<e.g. ESP32-S3-DevKitC-1 | STM32F411>`
- **Framework / SDK:** `<e.g. ESP-IDF v5 | PlatformIO Arduino | STM32Cube>`
- **Power Rail & Logic Level:** `<e.g. 5V USB-C -> 3.3V LDO, 3.3V GPIO only>`

## 2. Pinout & Bus Mapping

| Signal Name | GPIO / Pin | Bus / Mode | Voltage | Connected Peripheral |
| :--- | :--- | :--- | :--- | :--- |
| `<e.g. I2C_SDA>` | `<GPIO 8>` | `I2C0` | `3.3V` | `<Sensor / OLED>` |

## 3. Safety & Verification Checklist
1. `<Watchdog enabled / brownout threshold>`
2. `<Serial / Logic Analyzer / HIL test case>`

# Temperature Monitoring and Logging System (ATmega32)

A microcontroller-based temperature monitoring system that reads an analog temperature sensor, converts it to digital using the ATmega32's internal ADC, displays the reading on a 16x2 LCD, and logs the value to an external EEPROM over I2C. Simulated in Proteus Design Suite and written in AVR Assembly.

## Project Overview

- **MCU:** ATmega32 (8-bit AVR)
- **Sensor:** LM35 analog temperature sensor (10 mV/°C)
- **Display:** 16x2 LCD (8-bit mode on PORTB)
- **Memory:** 24C02B EEPROM via I2C (SCL = PC0, SDA = PC1)
- **Clock:** 16 MHz crystal oscillator
- **Language:** AVR Assembly
- **Simulation:** Proteus Design Suite

## How It Works

1. LM35 outputs an analog voltage proportional to temperature.
2. ATmega32 reads it on ADC channel 0 (PA0).
3. The 10-bit ADC value is converted to °C: `Temp = (ADC_Value × 500) / 1024`
4. The temperature is shown on the LCD.
5. The value is written to the 24C02B EEPROM, incrementing the address each reading (wraps at 256).
6. A 1-second delay separates each reading cycle.

## Folder Structure

```
SNS/
├── README.md
├── src/
│   └── temperature-monitor.asm    # AVR Assembly source
├── docs/
│   ├── report.docx                # Full project report
│   └── report.pdf                 # Full project report (PDF)
└── images/
    ├── circuit-design.jpeg        # Proteus circuit schematic
    └── components.jpeg            # Component list
```

## Circuit

The schematic below shows the full design in Proteus: LM35 on PA0, LCD on PORTB, EEPROM on PC0/PC1, and a 16 MHz crystal with decoupling capacitors.

![Circuit design](images/circuit-design.jpeg)

## Components

| Component | Role |
|-----------|------|
| ATmega32 | Central controller |
| LM35 | Analog temperature input |
| 16x2 LCD | Real-time temperature display |
| 24C02B EEPROM | Temperature log storage (I2C) |
| Crystal (16 MHz) | System clock |
| Capacitors (22pF, 1μF) | Oscillator stabilization / decoupling |
| Resistor (10kΩ) | I2C pull-up on SDA/SCL |
| Power Supply | 5V DC |

![Component list](images/components.jpeg)

## Assembly Code

The full source is in `src/temperature-monitor.asm`. Key routines: `lcd_init`, `adc_init`, `i2c_init`, `adc_read_channel_0`, `mul16`, `div16`, `eeprom_write`, `delay_1s`. The main loop reads ADC, calculates °C, displays it, writes to EEPROM, increments the address, and delays 1 second before repeating.

## Author
Meesam Abbas

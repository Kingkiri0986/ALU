# STM32 Temperature Logger

## Overview
This project logs temperature data using STM32 and sends it over UART.

## Hardware Used
- STM32F103C8
- LM35 Temperature Sensor
- USB-UART Converter

## Software & Tools
- C
- STM32CubeIDE
- HAL Drivers

## System Architecture
![Block Diagram](images/block_diagram.png)

## Features
- UART interrupt-based communication
- I2C sensor interface
- Modular driver design

## How It Works
1. Sensor reads temperature
2. MCU processes data
3. UART transmits values

## How to Build & Flash
1. Open project in STM32CubeIDE
2. Build
3. Flash using ST-Link

## Results
![Output](images/output.jpg)

## What I Learned
- UART interrupt handling
- Peripheral configuration

## Future Improvements
- Add SD card logging
- Low power mode

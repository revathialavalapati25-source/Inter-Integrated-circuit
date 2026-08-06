# Inter-Integrated Circuit (I²C) Protocol using Verilog HDL

## Overview

This project implements a simplified I²C communication system using Verilog HDL. It demonstrates communication between an I²C Master and an I²C Slave over two serial lines:

- SDA (Serial Data Line)
- SCL (Serial Clock Line)

The design supports:
- Start Condition
- Stop Condition
- 7-bit Slave Address
- Write Operation
- Read Operation
- ACK Generation
- Simulation using Icarus Verilog and GTKWave

---

## Features

- Single Master
- Single Slave
- 7-bit Address
- Read/Write Support
- ACK Detection
- Verilog Testbench
- Simulation Waveforms

---

## Block Diagram

         +-------------+
         | I2C Master  |
         +-------------+
             |     |
            SDA   SCL
             |     |
         +-------------+
         | I2C Slave   |
         +-------------+

---

## Project Structure

I2C-Verilog/
├── src/
├── testbench/
├── simulations/
└── README.md

---

## Software Required

- Icarus Verilog
- GTKWave
- ModelSim (Optional)
- Vivado (Optional)

---

## Compile

iverilog -o i2c src/*.v testbench/i2c_tb.v

## Run

vvp i2c

## View Waveform

gtkwave dump.vcd

---

## Applications

- EEPROM
- RTC
- Sensors
- ADC/DAC
- Microcontrollers
- FPGA Designs

---

## Author

Name:
Department:
College:
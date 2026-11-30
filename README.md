# Open Source Inductorless 180nm BiCMOS L-Band LNA

This project is released under the MIT License. Copyright 2026 Charlie Sands & Lena Conde Araujo.

## Overview

This project intends to develop an integrated L-band block down converter including a low-noise amplifier, down converting mixer, and integrated local oscillator on the GF180MCU 180nm CMOS process node.  As a stepping stone towards this goal, we are targeting a tape-out of a noise amplifier through Wafer.Space on GF180MCU thanks to the Open Circuit Design Chipalooza Challenge.  This low-noise amplifier will validate many of the components which will be used on the down converter and allow for more detailed process characterization at microwave frequencies.

All components of the design target broadband operation between approximately 300 MHz and 2 GHz, will allow for down conversion of interesting signals in the UHF, L, and S band spectra. An integrated oscillator will provide a switchable L-band local oscillator signal to the mixer, allowing for standalone operation of the circuit as an integrated low-noise block (LNB) for applications such as reception of GOES weather satellite HRIT transmissions, GPS, and amateur radio (23 cm band).

Our goal is to develop this project using only open source tools, as such the tool chain used is:

- QUCS-S for schematic design and validation
- NGSpice for circuit simulation
- OpenEMS for full wave electromagnetic simulations
- KLayout for layout

A subset of the target performance metrics submitted in the proposal for our project is included in the table below.

| Parameter                           | Minimum   | Typical   | Maximum |
| ----------------------------------- | --------- | --------- | ------- |
| Frequency Range                     | 900 MHz   | 1.7 GHz   | 2 GHz   |
| Power Gain                          | 10 dB     | 18 dB     | 27 dB   |
| Noise Figure                        | 2.2 dB    | 3 dB      | 7 dB    |
| Input Return Loss w/ Package (S11)  | -15 dB    | -20 dB    | -25 dB  |
| Output Return Loss w/ Package (S22) | -10 dB    | -15 dB    | -20 dB  |
| IIP3                                | -12.5 dBm | -11.5 dBm | -10 dBm |
| DC Power Consumption                | 15 mW     | 35 mW     | 130 mW  |
| Voltage Supply                      | —         | 5 V       | —       |
| Temperature Stability               | -25 °C    | —         | 125 °C  |



## Architecture

![LNA Block Diagram](/Images/LNA_Diagram.png)

*Most Up-To-Date Schematic: Schematic/LNA/LNAMkII.sch*

## Schematic Simulations

### S Parameter Corner Test Bench

![S Parameter](/Images/Schematic/s_parameters_corners.svg)

### S Parameter Monte Carlo Test Bench

![S Parameter MC](/Images/Schematic/mc_sp_data.svg)

### Temperature Test Bench

![Temp](/Images/Schematic/temp_corners.svg)

### Power Consumption Test Bench

![Power](/Images/Schematic/power_corners.svg)

### Voltage Supply Test Bench

![Supply](/Images/Schematic/supply_corners.svg)

### Gain Compression Test Bench

![Compression](/Images/Schematic/compression_corners.svg)

### Linearity Test Bench

![Linearity](/Images/Schematic/linearity_corners.svg)


## Layout Simulations

### S Parameter Corner Test Bench

![S Parameter](/Images/Layout/s_parameters_corners.svg)

### S Parameter Monte Carlo Test Bench

![S Parameter MC](/Images/Layout/mc_sp_data.svg)

### Temperature Test Bench

![Temp](/Images/Layout/temp_corners.svg)

### Power Consumption Test Bench

![Power](/Images/Layout/power_corners.svg)

### Voltage Supply Test Bench

![Supply](/Images/Layout/supply_corners.svg)

### Gain Compression Test Bench

![Compression](/Images/Layout/compression_corners.svg)

### Linearity Test Bench

![Linearity](/Images/Layout/linearity_corners.svg)

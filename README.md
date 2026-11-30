# Open Source Inductorless 180nm BiCMOS L-Band LNA

This project is released under the MIT License. Copyright 2026 Charlie Sands & Lena Conde Araujo.

## Overview

This project intends to develop an integrated L-band block down converter including a low-noise amplifier, down converting mixer, and integrated local oscillator on the GF180MCU 180nm CMOS process node.  As a stepping stone towards this goal, we are targeting a tape-out of a noise amplifier through Wafer.Space on GF180MCU thanks to the Open Circuit Design Chipalooza Challenge.  This low-noise amplifier will validate many of the components which will be used on the down converter and allow for more detailed process characterization at microwave frequencies.

All components of the design target broadband operation between approximately 200 MHz and 2 GHz, will allow for amplification of interesting signals in the UHF, L, and S band spectra. Applications include reception of GOES weather satellite HRIT transmissions, GPS, ISM transmissions (900 MHz LoRa, etc.), and amateur radio (70 cm, 33 cm and 23 cm bands).

This circuit is designed to have a similar function as Infineon's SiGe BGA series amplifiers (such as the [BGA641](https://www.infineon.com/assets/row/public/documents/30/49/infineon-bga614-datasheet-en.pdf)).

Our goal is to develop this project using only open source tools, as such the tool chain used is:

- QUCS-S for schematic design and validation
- NGSpice for circuit simulation
- OpenEMS for full wave electromagnetic simulations
- KLayout for layout

The target performance metrics for the LNA is included in the table below.

| Parameter                           | Minimum   | Typical   | Maximum |
| ----------------------------------- | --------- | --------- | ------- |
| Frequency Range                     | 200 MHz   | 1.7 GHz   | 2 GHz   |
| Power Gain                          | 10 dB     | 20 dB     | 34 dB   |
| Input Return Loss w/ Package (S11)  | -6 dB     | -5 dB     | -4 dB   |
| Output Return Loss w/ Package (S22) | -3 dB     | -4 dB     | -6 dB   |
| IIP3                                | -19 dBm   | -13 dBm   | -10 dBm |
| OP1dB                               | -30 dBm   | -26 dBm   | -18 dBm |
| DC Power Consumption                | 30 mW     | 50 mW     | 60 mW   |
| Voltage Supply                      | 3.0 V     | 3.3 V     | 3.4 V   |
| Temperature Stability               | -25 °C    | 25 °C     | 125 °C  |

The main pitfall of this design is the lack of a high power output drive stage.  This would not be problematic if the LNA was integrated into a larger on-chip communications system, but it limits the stand alone performance of the device.  I have not found a good way to drive a high frequency analog signal off chip in GF180MCU.

## LNA Architecture

![LNA Block Diagram](/Images/LNA_Diagram.png)

The design is made up of six components, an input buffer, two gain stages, an output buffer and a bias generator (called the "reference").  The input buffer is an actively loaded nMOS common gate amplifier stage.  It provides input matching and buffers the signal to the next amplifier stage.  Each gain stage is an actively loaded cascode common source nMOS amplifier.  The two stages are identical.  These provide large amounts of voltage gain to the signal.  The output stage is a resistively bipolar source follower.  It provides impedance transformation from the high impedance nMOS gain stages to the 50 Ohm output impedance of the device while maintaining the voltage level.  All stages except for the output feature common mode control amplifiers that allow them to be cascaded.  The reference provides bias voltages to the various active loads and cascoded devices based on the harness bandgap reference and DACs. A simplified AC schematic of the LNA is shown above.

### Input Buffer

![Impedance Matching Network Schematic](Images/Input_Buffer.png)

*Most Up-To-Date Schematic: Schematic/Input Buffer/InputBuffer.sch*

The input buffer is a common gate amplifier that provides a high quality impedance match between the source, and adds voltage gain to the system and the input of the LNA and performs an impedance conversion from the 50Ω input impedance of the circuit to the high impedance CMOS stages, where realizing voltage gain is easy.  The source loading resistor, in series with the input reactance of the common gate amplifier (proportional to 1/g<sub>m</sub>) is matched such that the input presents a nearly flat 50Ω impedance across the frequency band.  The match is fairly good.

|Name|Type|Width|Length|Oxide Thickness|
|-------|-----|-------|--------|-------------------|
| M1 | pfet | 50.0u | 0.28u | Thin (3v3) |
| M2 | nfet | 50.0u | 0.28u | Thin (3v3) |
| R2 | ppolyf_s | 1u | 9u | - |


### Gain Stage

![Gain Stage Schematic](Images/Gain_Stage.png)

*Most Up-To-Date Schematic: Schematic/Gain Stage/GainStage.sch*

The CMOS gain stage increases the voltage level of the input signal.  A net power loss is incurred through the CMOS stages of the low noise block.  The power is "recovered" as the signal is buffered out by the output stage in the frequency converter.  The gain stage is a cascoded class A nMOS amplifier with active loading and an integrated common mode output controller.  Three identical gain stages are ganged together to provide the necessary voltage gain in the front-end.  There is a degeneration resistor placed between the active load and the cascode stages in order to flatten gain and increase stability.  The amount of resistance can be adjusted to reach a desired performance.

|Name|Type|Width|Length|Oxide Thickness|
|-------|-----|-------|--------|-------------------|
| M15 | pfet | 50.0u | 0.28u | Thin (3v3) |
| M13 | nfet | 50.0u | 0.28u | Thin (3v3) |
| M16 | nfet | 50.0u | 0.28u | Thin (3v3) |
| R1 | ppolyf_s | 1u | 10u | - |

### pMOS Error Amplifier

![pMOS Error Amplifier Schematic](Images/PMOS_Error_Amp.png)

*Most Up-To-Date Schematic: Schematic/Error Amplifier/ErrorAmplifierPMOS.sch*

The common mode output control for both the gain stages and the input buffer is achieved with a pMOS operational transconductance amplifier acting as an error amplifier on the output DC level.  Very small transistors are intentionally used on this component in order to limit the frequency response and load capacitance of the error amplifier.  Small transistors suffer from poor matching between identical devices fortunately [Monte Carlo simulations](<Schematic/Gain Stage/Testing/Characterization.md>) showed DC output level errors from mismatch in the control amplifier did not have a significant effect on system performance.  Increasing the size of the devices resulted in poor performance or oscillations in the output due to capacitive loading and coupling through the amplifier.

|Name|Type|Width|Length|Oxide Thickness|
|-------|-----|-------|--------|-------------------|
| M8 | pfet | 0.6u | 0.3u  | Thin (3v3) |
| M11 | pfet | 0.6u | 0.3u | Thin (3v3) |
| M1 | nfet | 0.6u | 0.3u | Thin (3v3) |
| M13 | nfet | 0.6u | 0.3u | Thin (3v3) |
| M12 | pfet | 0.6u | 0.3u | Thin (3v3) |


### Bipolar Output Buffer

![Output Buffer](Images/Output_Buffer.png)

*Most Up-To-Date Schematic: Schematic/Output Buffer/OutputBuffer.sch*

The lower output impedance of the NPN bipolar transistors included in the PDK makes it a good candidate to buffer out the amplified signal.  The buffer is a simple resistively loaded emitter follower stage, biased by the DC output of the CMOS stages.  Although the output is not efficient as it probably could be with more advanced topologies, this design is small, simple and does not risk adding feedback to the system that could cause oscillations.

|Name|Type|Width|Length|Oxide Thickness|
|-------|-----|-------|--------|-------------------|
| R3 | ppolyf_u_1k | 4u | 4u | - |
| Q1 | NPN_10P00X10P00 | - | - | - |


#### Reference

![Reference](Images/Reference.png)

*Most Up-To-Date Schematic: Schematic/Reference/Reference.sch*

Two LDO circuit with output voltages set by a high-res poly resistor divider are used to create a 1.7V and 2.5V bias reference on the chip.  The LDOs rely on the band gap voltage reference on the harness in order to generate the correct voltage.  Within the LNB there are some places where the band gap reference is directly used for biasing.  If this is unacceptable due to harnessing constraints, an additional stage buffer stage can be added. In the LNB stages the 1.7 V rail generally serves as the reference for the common mode output controllers and the 2.5 V rail serves as a bias point for the cascoded nMOS transistors in the gain stages.  In the Gilbert cell the 1.2 V from the band gap reference is also used.

Preliminary testing and characterization of the voltage reference is available [here](Schematic/Reference/Characterization.md).

|Name|Type|Width|Length|Oxide Thickness|
|-------|-----|-------|--------|-------------------|
| M1 | nfet | 10u | 4u | Thick (6v0) |
| M2 | nfet | 10u | 4u | Thick (6v0) |
| M3 | nfet | 10u | 4u | Thick (6v0) |
| M4 | pfet | 0.6u | 0.3u | Thin (3v3) |
| M5 | nfet | 10u | 4u | Thick (6v0) |
| C2 | cap_mim_2f0fF | 11u | 22u | - |
| R5 | ppolyf_u_1k | 1u | 20u | - |

#### LDO

![LDO](Images/LDO.png)

*Most Up-To-Date Schematic: Schematic/Reference/LDO.sch*

A simple LDO for biasing was created by adding an output buffer transistor to a five transistor differential amplifier.  The arbitrary output voltage is divided and compared to a reference level.  The reference level in this design is provided by the harness band gap reference.  This basic LDO topology has limited accuracy, but the bias points of these transistors does not need to be extremely accurate.

|Name|Type|Width|Length|Oxide Thickness|
|-------|-----|-------|--------|-------------------|
| M1 | pfet | 80u | 10u | Thick (6v0) |

#### nMOS Error Amplifier

![nMOS Error Amplifier Schematic](Images/NMOS_Error_Amp.png)

*Most Up-To-Date Schematic: Schematic/Error Amplifier/ErrorAmplifierNMOS.sch*

The output control for the reference LDOs is provided by the above nMOS error amplifier.  The transistors of the nMOS error amplifier are much larger than those of the pMOS error amplifier because matching is of greater concern than gain or frequency response.

|Name|Type|Width|Length|Oxide Thickness|
|-------|-----|-------|--------|-------------------|
| M1 | pfet | 10u | 4u | Thick (6v0) |
| M2 | pfet | 10u | 4u | Thick (6v0) |
| M3 | nfet | 10u | 4u | Thick (6v0) |
| M4 | nfet | 10u | 4u | Thick (6v0) |
| M5 | nfet | 10u | 4u | Thick (6v0) |


#### Integrated LNA

![Integrated LNA](Images/LNA.png)

*Most Up-To-Date Schematic: Schematic/LNA/LNA.sch*

These components integrate together as above.

Preliminary testing and characterization of the LNA is available [here](Schematic/LNA/Characterization.md).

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



## Validation Instructions

The instructions must be followed in order to ensure all dependencies are satisfied.

### PDK Selection

First, select the correct PDK in the IIC-OSIC-TOOLS container with the following command.

```
sak-pdk gf180mcuD
```

### Schematic Level Performance Validation

To verify the performance of the schematic level simulations of the LNA, enter the `Schematic` directory.

Next, open following file in QUCS-S and update the `CUSTOM1` Nutmeg script's first line (starting with `cd`) to include the correct absolute path to your repository.

```
LNA/Testing/LNA_Testing_S_Parameters_MC.sch
```

Then run the following command.
```
make validate-sch
```

This will configure the simulation test benches for all corners, simulate the circuit in QUCS-S, save the performance data to ngspice data files and generate plots, in the form of the following SVG images, showing the performance.

```
Schematic/LNA/Testing/LNA_Testing_S_Parameters_corners/s_parameters_corners.svg
Schematic/LNA/Testing/LNA_Testing_S_Parameters_MC/mc_sp_data.svg
Schematic/LNA/Testing/LNA_Testing_Temp_corners/temp_corners.svg
Schematic/LNA/Testing/LNA_Testing_Power_corners/power_corners.svg
Schematic/LNA/Testing/LNA_Testing_Supply_corners/supply_corners.svg
Schematic/LNA/Testing/LNA_Testing_Compression_corners/compression_corners.svg
Schematic/LNA/Testing/LNA_Testing_Linearity_corners/linearity_corners.svg
```

Verify that these performance metrics match the specifications.

### Layout LVS and DRC Validation

To generate the netlists needed for LVS, navigate to the `Schematic` directory in the repository root and run the following command.

```
make lvs-net-gen
```

This will run qucs-s, generating the following spice netlist files

```
Schematic/Netlists/gain_stage_netlist.cir
Schematic/Netlists/input_buffer_netlist.cir
Schematic/Netlists/output_buffer_netlist.cir
Schematic/Netlists/reference_netlist.cir
```

### Layout LVS and DRC Validation

To verify the layout passes LVS and DRC navigate to the `Layout` directory in the repository root and run the following command.

```
make validate
```

This will run klayout LVS and DRC, generating the following files

```
Layout/LNA/drc_results.txt
Layout/LNA/lvs_results.txt
```

If LVS and DRC checks all pass, these files should include the following text:
#### drc_results.txt
```
DRC Succeeded!
```
#### lvs_results.txt
```
Output Buffer LVS Succeeded!
Input Buffer LVS Succeeded!
Gain Stage LVS Succeeded!
Reference LVS Succeeded!
```

### Layout Parasitic Extraction

To extract layout parasitics navigate to the `Layout` directory in the repository root and run the following command.
```
make pex
```

If the layout parasitics were extracted successfully, the following netlist should now exist:
```
Layout/TOP_fixed.pex
```

Note that this file is not extracted directly from KLayout, it is post-processed by a python script that removes an erroneous short between the BJT base and emitter caused by a PDK error.

### Layout Level Performance Validation

To verify the performance of the layoyt level simulations of the LNA, enter the `Schematic` directory.

Next, open following file in QUCS-S and update the `CUSTOM1` Nutmeg script's first line (starting with `cd`) to include the correct absolute path to your repository.

```
LNA/Testing/LNA_Layout_Testing_S_Parameters_MC.sch
```

Then run the following command.
```
make validate-lay
```

This will configure the simulation test benches for all corners, simulate the circuit in QUCS-S, save the performance data to ngspice data files and generate plots, in the form of the following SVG images, showing the performance.

```
Schematic/LNA/Testing/LNA_Layout_Testing_S_Parameters_corners/s_parameters_corners.svg
Schematic/LNA/Testing/LNA_Layout_Testing_S_Parameters_MC/mc_sp_data.svg
Schematic/LNA/Testing/LNA_Layout_Testing_Temp_corners/temp_corners.svg
Schematic/LNA/Testing/LNA_Layout_Testing_Power_corners/power_corners.svg
Schematic/LNA/Testing/LNA_Layout_Testing_Supply_corners/supply_corners.svg
Schematic/LNA/Testing/LNA_Layout_Testing_Compression_corners/compression_corners.svg
Schematic/LNA/Testing/LNA_Layout_Testing_Linearity_corners/linearity_corners.svg
```

Verify that these performance metrics match the specifications.


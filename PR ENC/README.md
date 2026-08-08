# 4-to-2 Priority Encoder using Verilog HDL

## Overview

This project implements a **4-to-2 Priority Encoder** using Verilog HDL. A priority encoder is a combinational logic circuit that converts multiple input signals into a binary code representing the highest-priority active input. If more than one input is active at the same time, the encoder outputs the binary code of the highest-priority input while ignoring the lower-priority inputs.

The priority order in this design is:

**D3 > D2 > D1 > D0**

A **Valid** output is also included to indicate whether at least one input is active.

## Features

* 4 input lines (D3–D0)
* 2-bit encoded output (Y1:Y0)
* Valid output signal
* Highest-priority input selection
* Verilog RTL implementation
* Testbench for functional verification
* GTKWave/ModelSim simulation support

## Block Diagram

```
          +----------------------+
D3 ------>|                      |
D2 ------>|                      |
D1 ------>| 4-to-2 Priority      |----> Y1
D0 ------>| Encoder              |----> Y0
           |                      |
           +----------------------+
                     |
                     +----> Valid
```

## Truth Table

| Inputs | Valid | Output |
| ------ | ----- | ------ |
| 0000   | 0     | 00     |
| 0001   | 1     | 00     |
| 001X   | 1     | 01     |
| 01XX   | 1     | 10     |
| 1XXX   | 1     | 11     |

## Folder Structure

```
Priority-Encoder/
├── rtl/
├── tb/
├── docs/
├── waveforms/
├── README.md
```

## Simulation

Compile:

```bash
iverilog -o priority priority_encoder.v priority_encoder_tb.v
```

Run:

```bash
vvp priority
```

Open waveform:

```bash
gtkwave priority_encoder.vcd
```

## Applications

* Interrupt controllers
* Keyboard encoding
* CPU interrupt handling
* Bus arbitration
* Digital communication systems

## Author

Your Name

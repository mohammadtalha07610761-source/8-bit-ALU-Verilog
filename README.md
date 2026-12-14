8-Bit ALU Design – RTL to GDSII

An 8-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL and implemented through the OpenROAD physical design flow using the GF180MCU 180 nm technology platform.

Project Overview

This project demonstrates the RTL-to-GDSII implementation of an 8-bit ALU. It covers RTL design, functional simulation, synthesis, physical design and final GDSII generation.

The ALU performs arithmetic, logical, shift, rotate and comparison operations based on a 4-bit selection input.

Specifications

Parameter| Details
Design| 8-Bit ALU
Data width| 8 bits
Operation select| 4 bits
HDL| Verilog
Technology| GF180MCU 180 nm
Physical design tool| OpenROAD
Synthesis tool| Yosys
Simulation| Icarus Verilog
Layout format| GDSII

Supported Operations

The ALU supports 16 operations:

- Addition
- Subtraction
- Multiplication
- Division
- Left shift
- Right shift
- Rotate left
- Rotate right
- AND
- OR
- XOR
- NOT
- NAND
- NOR
- Greater-than comparison
- Equality comparison

Design Flow

1. RTL design using Verilog HDL.
2. Testbench development.
3. Functional simulation and waveform verification.
4. RTL synthesis using Yosys.
5. Floorplanning.
6. Placement.
7. Clock-tree stage, where applicable to the configured flow.
8. Global and detailed routing.
9. Final physical design database and GDSII generation.

Simulation Waveform

The following image shows the ALU simulation waveform.

"ALU Simulation Waveform" (alu_waveform.png)

Physical Design Layout

Final physical layout generated using the GF180MCU 180 nm platform.

"ALU Physical Layout" (physical-design/alu_layout.png)

Final Design Files

File| Description
"physical-design/6_final.gds"| Final GDSII layout
"physical-design/6_final.odb"| Final OpenROAD database
"physical-design/alu_layout.png"| Physical layout screenshot

Reports

Physical design reports are available in the "reports/" directory.

- "3_detailed_place.rpt"
- "3_global_place.rpt"
- "5_global_route.rpt"
- "5_route_drc.rpt"
- "6_finish.rpt"

Repository Structure

8-bit-ALU-Verilog/
│
├── physical-design/
│   ├── 6_final.gds
│   ├── 6_final.odb
│   ├── alu_layout.png
│   └── README.md
│
├── reports/
│   ├── 3_detailed_place.rpt
│   ├── 3_global_place.rpt
│   ├── 5_global_route.rpt
│   ├── 5_route_drc.rpt
│   └── 6_finish.rpt
│
├── alu.v
├── design.sv
├── testbench.sv
├── alu.vcd
├── alu_waveform.png
├── config.mk
└── constraint.sdc

Learning Outcomes

- RTL design using Verilog HDL.
- Functional verification using testbenches.
- Understanding synthesis and netlist generation.
- Physical design implementation.
- Understanding the RTL-to-GDSII flow.
- Working with OpenROAD, Yosys and GF180 technology files.

Author

Mohammad Talha

Electronics and Communication Engineering

GitHub: "8-bit-ALU-Verilog" (https://github.com/mohammadtalha07610761-source/8-bit-ALU-Verilog)

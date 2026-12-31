# PicoRV32-Style Processor Simulation

## Project Overview
This project demonstrates a simplified 32-bit RISC-V-style processor using Verilog HDL. It models basic instruction execution through fetch, decode, and execute states.

## Features
- 32-bit data processing
- Parameterized register configuration
- Fetch, decode, and execute states
- Addition operation
- Subtraction operation
- Bitwise AND operation
- Bitwise OR operation
- Clock and reset functionality

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Project Files
- `picorv32_processor.v` – Processor design
- `picorv32_processor_tb.v` – Testbench
- `picorv32_waveform.vcd` – Simulation waveform

## Simulation
Compile the design:

```bash
iverilog -g2012 -o picorv32_sim picorv32_processor.v picorv32_processor_tb.v
```

Run the simulation:

```bash
vvp picorv32_sim
```

Open the waveform:

```bash
gtkwave picorv32_waveform.vcd
```

## Expected Operations
| Operation | Expected Result |
|---|---:|
| Addition (10 + 20) | 30 |
| Subtraction (10 - 20) | -10 |
| Bitwise AND | 0 |
| Bitwise OR | 30 |

## Learning Outcomes
- Understood basic processor execution states.
- Practiced Verilog RTL design.
- Learned testbench development and simulation.
- Observed processor outputs using GTKWave.

## Note
This is a simplified educational RISC-V-style processor model. It is not the official PicoRV32 processor core.

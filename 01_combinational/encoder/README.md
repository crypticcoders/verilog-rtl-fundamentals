# 8-to-3 Priority Encoder (with Valid Flag)

Synthesizable Verilog RTL design and testbench for an **8-to-3 Priority Encoder**, verified in **Intel Quartus Prime** and **ModelSim**.

## Overview
Encodes an 8-bit active-high input (`in[7:0]`) into the 3-bit binary index (`y[2:0]`) of the **highest-priority active bit** (`in[7]` highest down to `in[0]` lowest). Asserts `valid = 1` whenever at least one input bit is active, and `valid = 0` when all inputs are `0`.

## Port Interface
| Port | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `in` | Input | 8-bit | Active-high input request lines |
| `y` | Output | 3-bit | Binary index of highest active bit |
| `valid` | Output | 1-bit | `1` if any input is active; `0` when idle (`8'h00`) |

## Verification
* Implemented using a synthesizable static `for` loop (`i = 0` to `7`) that unrolls into a priority multiplexer chain.
* Verified across idle (`8'b00000000`), single-bit walking-1 patterns, and multi-bit priority conflicts (`8'b00010101`, `8'b10101010`, `8'b01000011`).

## Files
* `priority_encoder_8to3.v` — Behavioral RTL module
* `tb_priority_encoder_8to3.v` — Testbench
* `waveform.png` — ModelSim simulation waveform

![8-to-3 Priority Encoder Waveform](waveform.png)

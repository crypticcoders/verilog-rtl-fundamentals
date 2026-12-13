# Verilog RTL Fundamentals

I am building this repository to learn Verilog HDL and digital design from scratch by coding, simulating, and verifying one RTL block at a time.

Daily RTL design and functional verification practice using **Verilog HDL**, **Intel Quartus Prime**, and **ModelSim-Altera**.

## Tools Used
- **Synthesis & RTL Viewer:** Intel Quartus Prime
- **Simulation & Waveforms:** ModelSim-Altera (NativeLink)

## Progress Log

| Day | Folder | Module | Description | Status |
| :--- | :--- | :--- | :--- | :--- |
| Day 1 | `01_combinational/day1_logic_gates` | `logic_gates.v` | Basic logic gates (AND, OR, NOT, NAND, NOR, XOR, XNOR) with testbench & waveform | Completed |
| Day 1 | `01_combinational/day1_full_adder` | `full_adder.v` | 1-bit Full Adder with exhaustive 8-case testbench & waveform | Completed |
| Day 2 | `01_combinational/full_subtractor` | `full_subtractor.v` | 1-bit Full Subtractor with exhaustive 8-case testbench & waveform | Completed |
| Day 2 | `01_combinational/ripple_carry4` | `ripple_carry.v` | 4-bit Ripple Carry Adder built structurally using four 1-bit Full Adders (512-case testbench & waveform) | Completed |
| Day 3 | `01_combinational/mux_16to1` | `mux.v` | 16-to-1 Multiplexer using behavioral dynamic indexing (`d[sel]`) with walking-1 testbench & waveform | Completed |
| Day 3 | `01_combinational/demux_1to16` | `demux.v` | 1-to-16 Demultiplexer using behavioral indexing (`y[sel] = din`) with exhaustive 32-case testbench & waveform | Completed |
| Day 4 | `01_combinational/decoder_3to8` | `decoder.v` | 3-to-8 Line Decoder with active-high enable (`en`) and exhaustive 16-case testbench & waveform | Completed |
| Day 4 | `01_combinational/priority_encoder_8to3` | `priority_encoder_8to3.v` | 8-to-3 Priority Encoder with `valid` flag implemented via static `for` loop, walking-1 & conflict testbench & waveform | Completed |

## Repository Structure
- `01_combinational/` — Basic combinational circuits, testbenches (`tb_*.v`), and simulation waveforms.

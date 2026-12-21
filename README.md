# Verilog

![simulate](https://github.com/tamper2005/Verilog/actions/workflows/simulate.yml/badge.svg)

My Verilog practice: gate-level and RTL designs of the standard combinational
and sequential circuits, each with a self-checking testbench. Simulated with
Icarus Verilog, waveforms viewed in GTKWave. Every push is tested
automatically by GitHub Actions (the badge above turns green when all pass).

## Layout

```
Verilog/
├── combinational/          one folder per circuit
│   └── 03_full_adder/
│       ├── full_adder.v        design
│       ├── tb_full_adder.v     self-checking testbench
│       ├── README.md           notes and result
│       └── wave.png            GTKWave screenshot (add your own)
├── sequential/
├── _template/              copy this to start a new circuit
├── run.bat                 run one circuit on Windows
├── run.sh                  run one circuit on Linux / macOS / Git Bash
├── run_all.sh              run every testbench (used by GitHub Actions)
└── .github/workflows/      automatic testing on every push
```

Each folder is self-contained: the run scripts compile every `.v` and `.sv`
file in it, with the testbench module named `tb` as the top.

## Run a circuit

Needs [Icarus Verilog](https://bleyer.org/icarus/) and GTKWave on your PATH.

```
run.bat combinational\03_full_adder          (Windows Command Prompt)
run.bat combinational\03_full_adder wave     (also opens GTKWave)

./run.sh combinational/03_full_adder          (Linux / macOS / Git Bash)
./run_all.sh                                  (run everything)
```

A passing run ends with `ALL TESTS PASSED`.

## Add a new circuit

1. Copy `_template` into `combinational/` or `sequential/` and rename it,
   for example `combinational/29_mux_8to1`.
2. Rename `my_design.v` and `tb_my_design.v`, write your design and the
   expected values in the testbench. Keep the testbench module named `tb`.
3. Run it until you see `ALL TESTS PASSED`.
4. Take a GTKWave screenshot, save it as `wave.png` in the folder.
5. Commit and push.

## Progress

### Combinational

| # | Circuit | Waveform added |
|---|---|---|
| 01 | [Basic logic gates](combinational/01_basic_gates) | ☐ |
| 02 | [Half adder](combinational/02_half_adder) | ☐ |
| 03 | [Full adder](combinational/03_full_adder) | ☐ |
| 04 | [Half subtractor](combinational/04_half_subtractor) | ☐ |
| 05 | [Full subtractor](combinational/05_full_subtractor) | ☐ |
| 06 | [4-bit ripple-carry adder](combinational/06_ripple_carry_adder_4bit) | ☐ |
| 07 | [2:1 multiplexer](combinational/07_mux_2to1) | ☐ |
| 08 | [4:1 multiplexer](combinational/08_mux_4to1) | ☐ |
| 09 | [1:4 demultiplexer](combinational/09_demux_1to4) | ☐ |
| 10 | [2:4 decoder](combinational/10_decoder_2to4) | ☐ |
| 11 | [4:2 encoder](combinational/11_encoder_4to2) | ☐ |
| 12 | [4:2 priority encoder](combinational/12_priority_encoder_4to2) | ☐ |
| 13 | [1-bit magnitude comparator](combinational/13_comparator_1bit) | ☐ |
| 14 | [Binary to Gray code](combinational/14_binary_to_gray) | ☐ |
| 15 | [Gray code to binary](combinational/15_gray_to_binary) | ☐ |
| 16 | [4-bit even parity generator](combinational/16_parity_generator_4bit) | ☐ |

### Sequential

| # | Circuit | Waveform added |
|---|---|---|
| 17 | [SR latch (NOR)](sequential/17_sr_latch) | ☐ |
| 18 | [Gated D latch](sequential/18_d_latch) | ☐ |
| 19 | [SR flip-flop](sequential/19_sr_flip_flop) | ☐ |
| 20 | [JK flip-flop](sequential/20_jk_flip_flop) | ☐ |
| 21 | [D flip-flop](sequential/21_d_flip_flop) | ☐ |
| 22 | [T flip-flop](sequential/22_t_flip_flop) | ☐ |
| 23 | [4-bit shift register (SIPO/SISO)](sequential/23_shift_register_4bit) | ☐ |
| 24 | [4-bit ripple counter](sequential/24_ripple_counter_4bit) | ☐ |
| 25 | [4-bit synchronous counter](sequential/25_sync_counter_4bit) | ☐ |
| 26 | [4-bit ring counter](sequential/26_ring_counter_4bit) | ☐ |
| 27 | [4-bit Johnson counter](sequential/27_johnson_counter_4bit) | ☐ |
| 28 | ["101" sequence detector (Mealy FSM)](sequential/28_sequence_detector_101) | ☐ |

### Next to practise

- [ ] 8:1 multiplexer
- [ ] 3:8 decoder
- [ ] BCD adder
- [ ] 4-bit carry-lookahead adder
- [ ] 4-bit up/down counter
- [ ] Universal shift register
- [ ] Moore version of the 101 detector

Bigger projects (ALU, FIFO, UART, RISC-V) get their own repositories.

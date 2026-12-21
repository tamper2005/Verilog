# 4-bit ripple-carry adder

Four full adders chained through their carries. The testbench checks all 512 input combinations.

## Files

| File | What it is |
|---|---|
| `rca4.v` | Design |
| `full_adder.v` | Also used by this design |
| `tb_rca4.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\06_ripple_carry_adder_4bit        (Windows)
./run.sh combinational/06_ripple_carry_adder_4bit        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/06_ripple_carry_adder_4bit/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

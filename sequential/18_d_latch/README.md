# Gated D latch

Transparent while EN = 1, holds while EN = 0. Built from NAND gates.

## Files

| File | What it is |
|---|---|
| `d_latch.v` | Design |
| `tb_d_latch.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat sequential\18_d_latch        (Windows)
./run.sh sequential/18_d_latch        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave sequential/18_d_latch/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

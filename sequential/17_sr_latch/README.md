# SR latch (NOR)

Two cross-coupled NOR gates. S = R = 1 is not allowed.

## Files

| File | What it is |
|---|---|
| `sr_latch_nor.v` | Design |
| `tb_sr_latch_nor.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat sequential\17_sr_latch        (Windows)
./run.sh sequential/17_sr_latch        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave sequential/17_sr_latch/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

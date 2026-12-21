# D flip-flop

RTL version (d_ff) and structural master-slave version (d_ff_ms) built from two D latches. The testbench checks both.

## Files

| File | What it is |
|---|---|
| `d_ff.v` | Design |
| `d_ff_ms.v` | Second (structural) version |
| `d_latch.v` | Also used by this design |
| `tb_d_ff.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat sequential\21_d_flip_flop        (Windows)
./run.sh sequential/21_d_flip_flop        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave sequential/21_d_flip_flop/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

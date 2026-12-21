# JK flip-flop

Like SR, but J = K = 1 toggles the output.

## Files

| File | What it is |
|---|---|
| `jk_ff.v` | Design |
| `tb_jk_ff.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat sequential\20_jk_flip_flop        (Windows)
./run.sh sequential/20_jk_flip_flop        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave sequential/20_jk_flip_flop/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

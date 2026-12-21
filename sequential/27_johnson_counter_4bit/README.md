# 4-bit Johnson counter

Twisted ring: 8 states from 4 flip-flops.

## Files

| File | What it is |
|---|---|
| `johnson_counter4.v` | Design |
| `tb_johnson_counter4.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat sequential\27_johnson_counter_4bit        (Windows)
./run.sh sequential/27_johnson_counter_4bit        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave sequential/27_johnson_counter_4bit/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

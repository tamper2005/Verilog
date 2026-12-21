# 4-bit ripple counter

Asynchronous counter: each stage is clocked by the previous stage.

## Files

| File | What it is |
|---|---|
| `ripple_counter4.v` | Design |
| `tb_ripple_counter4.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat sequential\24_ripple_counter_4bit        (Windows)
./run.sh sequential/24_ripple_counter_4bit        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave sequential/24_ripple_counter_4bit/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

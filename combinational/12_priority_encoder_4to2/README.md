# 4:2 priority encoder

Highest-numbered active input wins; V = 1 when any input is active.

## Files

| File | What it is |
|---|---|
| `priority_encoder4.v` | Design |
| `tb_priority_encoder4.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\12_priority_encoder_4to2        (Windows)
./run.sh combinational/12_priority_encoder_4to2        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/12_priority_encoder_4to2/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

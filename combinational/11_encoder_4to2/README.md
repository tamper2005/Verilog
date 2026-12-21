# 4:2 encoder

Outputs the index of the single active input (assumes one-hot input).

## Files

| File | What it is |
|---|---|
| `encoder4to2.v` | Design |
| `tb_encoder4to2.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\11_encoder_4to2        (Windows)
./run.sh combinational/11_encoder_4to2        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/11_encoder_4to2/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

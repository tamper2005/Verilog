# 2:4 decoder

Turns a 2-bit code into four one-hot outputs.

## Files

| File | What it is |
|---|---|
| `decoder2to4.v` | Design |
| `tb_decoder2to4.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\10_decoder_2to4        (Windows)
./run.sh combinational/10_decoder_2to4        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/10_decoder_2to4/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

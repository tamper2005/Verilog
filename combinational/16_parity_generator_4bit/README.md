# 4-bit even parity generator

P = A ^ B ^ C ^ D, so data plus P always has an even number of 1s.

## Files

| File | What it is |
|---|---|
| `parity_gen4.v` | Design |
| `tb_parity_gen4.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\16_parity_generator_4bit        (Windows)
./run.sh combinational/16_parity_generator_4bit        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/16_parity_generator_4bit/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

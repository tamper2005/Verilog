# 2:1 multiplexer

Y = S ? I1 : I0, built from gates.

## Files

| File | What it is |
|---|---|
| `mux2.v` | Design |
| `tb_mux2.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\07_mux_2to1        (Windows)
./run.sh combinational/07_mux_2to1        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/07_mux_2to1/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

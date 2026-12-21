# 1:4 demultiplexer

Sends D to the output chosen by S1 S0.

## Files

| File | What it is |
|---|---|
| `demux4.v` | Design |
| `tb_demux4.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\09_demux_1to4        (Windows)
./run.sh combinational/09_demux_1to4        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/09_demux_1to4/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

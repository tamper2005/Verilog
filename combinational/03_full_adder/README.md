# Full adder

Adds two bits plus a carry-in, built from two half-adder stages and an OR gate.

## Files

| File | What it is |
|---|---|
| `full_adder.v` | Design |
| `tb_full_adder.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\03_full_adder        (Windows)
./run.sh combinational/03_full_adder        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/03_full_adder/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

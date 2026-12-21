# Half subtractor

Computes A - B. Diff = A ^ B, Borrow = ~A & B.

## Files

| File | What it is |
|---|---|
| `half_subtractor.v` | Design |
| `tb_half_subtractor.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\04_half_subtractor        (Windows)
./run.sh combinational/04_half_subtractor        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/04_half_subtractor/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

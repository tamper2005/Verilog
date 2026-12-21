# 4-bit shift register (SIPO/SISO)

Data shifts one stage per clock; read Q[3:0] in parallel or SOUT serially.

## Files

| File | What it is |
|---|---|
| `shift_reg4.v` | Design |
| `tb_shift_reg4.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat sequential\23_shift_register_4bit        (Windows)
./run.sh sequential/23_shift_register_4bit        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave sequential/23_shift_register_4bit/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

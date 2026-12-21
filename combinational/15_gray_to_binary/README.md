# Gray code to binary

Cascaded XORs from the MSB down.

## Files

| File | What it is |
|---|---|
| `gray2bin.v` | Design |
| `tb_gray2bin.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\15_gray_to_binary        (Windows)
./run.sh combinational/15_gray_to_binary        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/15_gray_to_binary/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

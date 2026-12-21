# Binary to Gray code

G = B ^ (B >> 1).

## Files

| File | What it is |
|---|---|
| `bin2gray.v` | Design |
| `tb_bin2gray.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat combinational\14_binary_to_gray        (Windows)
./run.sh combinational/14_binary_to_gray        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave combinational/14_binary_to_gray/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

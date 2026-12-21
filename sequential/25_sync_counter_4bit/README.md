# 4-bit synchronous counter

RTL version (q <= q + 1) and structural version from T flip-flops and AND gates. The testbench checks both.

## Files

| File | What it is |
|---|---|
| `sync_counter4.v` | Design |
| `sync_counter4_struct.v` | Second (structural) version |
| `t_ff.v` | Also used by this design |
| `tb_sync_counter4.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat sequential\25_sync_counter_4bit        (Windows)
./run.sh sequential/25_sync_counter_4bit        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave sequential/25_sync_counter_4bit/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

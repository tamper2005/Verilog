# "101" sequence detector (Mealy FSM)

Raises z for one cycle each time the input completes 1-0-1, overlapping matches included.

## Files

| File | What it is |
|---|---|
| `seq_detect_101.v` | Design |
| `tb_seq_detect_101.v` | Self-checking testbench |

## Run

From the repository's top folder:

```
run.bat sequential\28_sequence_detector_101        (Windows)
./run.sh sequential/28_sequence_detector_101        (Linux / macOS / Git Bash)
```

Then open the waveform with `gtkwave sequential/28_sequence_detector_101/wave.vcd`.

## Result

- [ ] Testbench passes
- [ ] Waveform screenshot added as `wave.png`

<!-- After you save a GTKWave screenshot in this folder as wave.png,
     delete these comment markers so the line below shows the picture.
![waveform](wave.png)
-->

## Notes

Write what you learned or anything that confused you here.

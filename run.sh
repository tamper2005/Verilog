#!/usr/bin/env bash
# Compile and simulate every .v / .sv file in one circuit folder.
# Usage:  ./run.sh combinational/03_full_adder
#         ./run.sh combinational/03_full_adder wave     (also opens GTKWave)
set -e
dir="${1:?Usage: ./run.sh <circuit-folder> [wave]}"
cd "$dir"
shopt -s nullglob
files=( *.v *.sv )
iverilog -g2012 -Wall -Wno-timescale -s tb -o sim "${files[@]}"
vvp -n sim | tee sim.log
if [ "$2" = "wave" ]; then gtkwave wave.vcd & fi
grep -q "ALL TESTS PASSED" sim.log

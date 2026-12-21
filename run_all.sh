#!/usr/bin/env bash
# Run every circuit's testbench and print a summary. Used by GitHub Actions.
pass=0; fail=0; failed=()
for d in combinational/*/ sequential/*/; do
  d="${d%/}"
  if ./run.sh "$d" > /dev/null 2>&1; then
    echo "PASS  $d"; pass=$((pass+1))
  else
    echo "FAIL  $d"; fail=$((fail+1)); failed+=("$d")
  fi
done
echo
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]

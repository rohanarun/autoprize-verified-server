#!/usr/bin/env bash
set -euo pipefail
# Independently replay every solved Spec.lean + Solution.lean on Lean 4.36.0
ok=0
fail=0
for sol in specs/*/*/Solution.lean; do
  dir="$(dirname "$sol")"
  tmp="$(mktemp -d)"
  cp "$dir/Spec.lean" "$tmp/Spec.lean"
  cp "$dir/Solution.lean" "$tmp/Solution.lean"
  if (cd "$tmp" && lean -o Spec.olean Spec.lean && LEAN_PATH=. lean Solution.lean); then
    ok=$((ok + 1))
  else
    echo "FAIL: $dir"
    fail=$((fail + 1))
  fi
  rm -rf "$tmp"
done
echo "Verified: $ok passed, $fail failed"
test "$fail" -eq 0

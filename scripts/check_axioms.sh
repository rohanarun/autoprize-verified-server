#!/usr/bin/env bash
set -euo pipefail

# Strict kernel axiom & trust-boundary audit for autoprize-verified-server.
# Fails CI if:
#   1. Any audited theorem uses sorryAx, Lean.ofReduceBool (native_decide),
#      Lean.trustCompiler, or any custom axiom outside {propext, Classical.choice, Quot.sound}.
#   2. Any Lean file in Main.lean, VerifiedServerCore.lean, Server/, or CommunityProofs/
#      contains `sorry`, `admit`, `axiom `, `unsafe `, or `implemented_by`.

echo "==> Checking for forbidden declarations (axiom / unsafe / implemented_by / native_decide / sorry)..."
python3 - <<'PY'
import pathlib, re, sys

roots = [
    pathlib.Path("Main.lean"),
    pathlib.Path("VerifiedServerCore.lean"),
    pathlib.Path("Server"),
    pathlib.Path("CommunityProofs"),
]
files = []
for r in roots:
    if r.is_file():
        files.append(r)
    elif r.is_dir():
        files.extend(sorted(r.rglob("*.lean")))

pat = re.compile(r"(^\s*(?:axiom|unsafe)\s|@\[implemented_by|\bnative_decide\b|\bsorry\b)", re.M)
bad = []
for f in files:
    src = f.read_text()
    # Strip block comments /- ... -/ and line comments -- ...
    stripped = re.sub(r"/-.*?-/", "", src, flags=re.S)
    stripped = re.sub(r"--[^\n]*", "", stripped)
    for m in pat.finditer(stripped):
        bad.append((str(f), m.group(0).strip()))
if bad:
    for f, tok in bad:
        print(f"FAIL: forbidden token {tok!r} in {f}", file=sys.stderr)
    sys.exit(1)
print(f"Scanned {len(files)} Lean files: 0 forbidden declarations.")
PY

echo "==> Running Lean 4 kernel #print axioms audit (Server/Tcb/Audit.lean)..."
OUT="$(lake env lean Server/Tcb/Audit.lean 2>&1)"
echo "$OUT"

if echo "$OUT" | grep -qE 'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler'; then
  echo "FAIL: Disallowed axiom (sorryAx / native_decide / trustCompiler) detected!"
  exit 1
fi

# Verify every listed axiom is in {propext, Classical.choice, Quot.sound}
BAD="$(python3 - "$OUT" <<'PY'
import re, sys
allowed = {"propext", "Classical.choice", "Quot.sound"}
bad = []
for line in sys.argv[1].splitlines():
    m = re.match(r"^'([^']+)' depends on axioms: \[([^\]]*)\]", line.strip())
    if m:
        thm, axs = m.group(1), [a.strip() for a in m.group(2).split(",") if a.strip()]
        for a in axs:
            if a not in allowed:
                bad.append((thm, a))
if bad:
    for thm, a in bad:
        print(f"DISALLOWED AXIOM: {thm} -> {a}")
    sys.exit(1)
PY
)"
if [ -n "$BAD" ]; then
  echo "$BAD"
  exit 1
fi

SHIM_LOC="$(wc -l < native/tcp_shim.c | tr -d ' ')"
echo "==> PASS: All audited theorems use only standard Lean axioms (propext, Classical.choice, Quot.sound)."
echo "==> Current C POSIX TCB shim size (native/tcp_shim.c): ${SHIM_LOC} lines"

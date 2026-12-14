/-
  Server/Tcb/Audit.lean — Machine-Checked Axiom Audit Gate

  CI executes `scripts/check_axioms.sh`, which runs this file through the Lean 4
  kernel and rejects the build if ANY theorem below depends on:
    • sorryAx
    • Lean.ofReduceBool / Lean.trustCompiler (native_decide)
    • any custom user-declared axiom

  Only Lean's standard logical axioms (`propext`, `Classical.choice`, `Quot.sound`)
  are permitted. Every new verified module wired into `Main.lean` MUST add its
  top-level theorems here.
-/

import VerifiedServerCore
import Server.Contracts

#print axioms VerifiedServerCore.encodeWalRecord_size
#print axioms VerifiedServerCore.wal_append_strict_monotonic
#print axioms VerifiedServerCore.appendWalBounded_cap
#print axioms VerifiedServerCore.kv_read_your_own_writes
#print axioms VerifiedServerCore.kv_key_isolation
#print axioms VerifiedServerCore.handleHttp_rejects_cl_te_smuggling
#print axioms VerifiedServerCore.handleHttp_rejects_conflicting_cl
#print axioms VerifiedServerCore.handleHttp_rejects_traversal

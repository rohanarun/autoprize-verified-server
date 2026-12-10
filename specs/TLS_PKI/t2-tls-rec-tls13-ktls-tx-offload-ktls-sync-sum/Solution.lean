-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1978)

import Spec
open Autoprize

theorem flush_sent (p : PTls13KtlsTxOffload9Pipe) (k : Nat) :
    (PTls13KtlsTxOffload9Flush p k).sent = p.sent + min p.pending k := by
  rfl

theorem flush_pending (p : PTls13KtlsTxOffload9Pipe) (k : Nat) :
    (PTls13KtlsTxOffload9Flush p k).pending = p.pending - min p.pending k := by
  rfl

theorem min_le_pending (a k : Nat) : min a k ≤ a := by
  omega

theorem solution : Statement := by
  intro p k
  rw [flush_sent, flush_pending]
  have h := min_le_pending p.pending k
  omega

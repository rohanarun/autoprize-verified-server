-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2005)

import Spec
open Autoprize

theorem flush_conserves (p : PTls13EmptyAppRec9Pipe) (k : Nat) :
    (PTls13EmptyAppRec9Flush p k).sent + (PTls13EmptyAppRec9Flush p k).pending = p.sent + p.pending := by
  unfold PTls13EmptyAppRec9Flush
  dsimp only
  have h : min p.pending k ≤ p.pending := Nat.min_le_left p.pending k
  omega

theorem solution : Statement := by
  intro p k
  exact flush_conserves p k

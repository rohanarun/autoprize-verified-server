-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2153)

import Spec
open Autoprize

theorem flush_conserves (p : PTls13ZeroCopyRing9Pipe) (k : Nat) :
    (PTls13ZeroCopyRing9Flush p k).sent + (PTls13ZeroCopyRing9Flush p k).pending = p.sent + p.pending := by
  first
    | (simp only [PTls13ZeroCopyRing9Flush] <;> omega)
    | (unfold PTls13ZeroCopyRing9Flush; dsimp only; omega)
    | grind [PTls13ZeroCopyRing9Flush]

theorem solution : Statement := by
  intro p k
  exact flush_conserves p k

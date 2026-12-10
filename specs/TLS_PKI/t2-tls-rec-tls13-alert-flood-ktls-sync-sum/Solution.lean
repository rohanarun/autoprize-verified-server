-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2084)

import Spec
open Autoprize

theorem flush_conserves (p : PTls13AlertFlood9Pipe) (k : Nat) :
    (PTls13AlertFlood9Flush p k).sent + (PTls13AlertFlood9Flush p k).pending = p.sent + p.pending := by
  first
    | (simp only [PTls13AlertFlood9Flush] <;> omega)
    | (unfold PTls13AlertFlood9Flush; dsimp only; omega)
    | grind [PTls13AlertFlood9Flush]

theorem solution : Statement := by
  intro p k
  exact flush_conserves p k

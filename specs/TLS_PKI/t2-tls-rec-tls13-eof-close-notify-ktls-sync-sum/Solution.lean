-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2112)

import Spec
open Autoprize

theorem flush_conserves (p : PTls13EofCloseNotify9Pipe) (k : Nat) :
    (PTls13EofCloseNotify9Flush p k).sent + (PTls13EofCloseNotify9Flush p k).pending = p.sent + p.pending := by
  first
    | (simp only [PTls13EofCloseNotify9Flush] <;> omega)
    | (unfold PTls13EofCloseNotify9Flush; dsimp only; omega)
    | grind [PTls13EofCloseNotify9Flush]

theorem solution : Statement := by
  intro p k
  exact flush_conserves p k

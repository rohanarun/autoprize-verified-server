-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2115)

import Spec
open Autoprize

theorem flush_conserves (p : PTls13KeyupdateReq9Pipe) (k : Nat) :
    (PTls13KeyupdateReq9Flush p k).sent + (PTls13KeyupdateReq9Flush p k).pending = p.sent + p.pending := by
  first
    | (simp only [PTls13KeyupdateReq9Flush] <;> omega)
    | (unfold PTls13KeyupdateReq9Flush; dsimp only; omega)
    | grind [PTls13KeyupdateReq9Flush]

theorem solution : Statement := by
  intro p k
  exact flush_conserves p k

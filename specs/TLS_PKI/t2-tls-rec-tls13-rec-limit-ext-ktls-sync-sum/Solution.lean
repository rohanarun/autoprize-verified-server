-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2128)

import Spec
open Autoprize

theorem flush_conserves (p : PTls13RecLimitExt9Pipe) (k : Nat) :
    (PTls13RecLimitExt9Flush p k).sent + (PTls13RecLimitExt9Flush p k).pending = p.sent + p.pending := by
  first
    | (simp only [PTls13RecLimitExt9Flush] <;> omega)
    | (unfold PTls13RecLimitExt9Flush; dsimp only; omega)
    | grind [PTls13RecLimitExt9Flush]

theorem solution : Statement := by
  intro p k
  exact flush_conserves p k

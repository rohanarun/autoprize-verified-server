-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #817)

import Spec
open Autoprize

theorem solution : Statement := by
  intro s h
  induction h with
  | init => simp
  | step _ hs _ =>
    cases hs <;> first | simp | grind

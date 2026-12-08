-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #313)

import Spec
open Autoprize

theorem step_preserves (initAddr : Nat) (s s' : PathState)
    (ih : s.activeAddr ∈ s.validated ∧ initAddr ∈ s.validated)
    (h : Step s s') :
    s'.activeAddr ∈ s'.validated ∧ initAddr ∈ s'.validated := by
  cases h with
  | sendChallenge => exact ih
  | recvResponse => simp [ih.2]

theorem reach_inv (initAddr : Nat) (s : PathState) (h : Reachable initAddr s) :
    s.activeAddr ∈ s.validated ∧ initAddr ∈ s.validated := by
  induction h with
  | base => simp
  | step _ hs ih => exact step_preserves initAddr _ _ ih hs

theorem solution : Statement := by
  intro initAddr s h
  exact reach_inv initAddr s h

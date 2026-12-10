-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2086)

import Spec
open Autoprize

theorem accept_le (used chunk : Nat) (h : used ≤ 4096) :
    PTls130rttStrike6AcceptEarly used chunk ≤ 4096 := by
  unfold PTls130rttStrike6AcceptEarly
  split <;> omega

theorem fold_le : ∀ (chunks : List Nat) (used : Nat), used ≤ 4096 →
    chunks.foldl PTls130rttStrike6AcceptEarly used ≤ 4096
  | [], used, h => h
  | c :: cs, used, h => fold_le cs (PTls130rttStrike6AcceptEarly used c) (accept_le used c h)

theorem solution : Statement := by
  intro chunks used h
  exact fold_le chunks used h

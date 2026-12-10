-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2103)

import Spec
open Autoprize

theorem accept_le (used chunk : Nat) (h : used ≤ 8192) :
    PTls130rttBloom6AcceptEarly used chunk ≤ 8192 := by
  unfold PTls130rttBloom6AcceptEarly
  split <;> omega

theorem foldl_le (chunks : List Nat) :
    ∀ used : Nat, used ≤ 8192 →
      chunks.foldl PTls130rttBloom6AcceptEarly used ≤ 8192 := by
  induction chunks with
  | nil =>
    intro used h
    simpa using h
  | cons c cs ih =>
    intro used h
    simp only [List.foldl]
    exact ih _ (accept_le used c h)

theorem solution : Statement := by
  intro chunks used h
  unfold PTls130rttBloom6FoldEarly
  exact foldl_le chunks used h

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2122)

import Spec
open Autoprize

theorem accept_le (used chunk : Nat) (h : used ≤ 1024) :
    PTls13EofCloseNotify6AcceptEarly used chunk ≤ 1024 := by
  unfold PTls13EofCloseNotify6AcceptEarly
  split <;> omega

theorem foldl_le (chunks : List Nat) :
    ∀ used : Nat, used ≤ 1024 →
      chunks.foldl PTls13EofCloseNotify6AcceptEarly used ≤ 1024 := by
  induction chunks with
  | nil =>
    intro used h
    simpa using h
  | cons c cs ih =>
    intro used h
    rw [List.foldl_cons]
    exact ih _ (accept_le used c h)

theorem solution : Statement := by
  intro chunks used h
  unfold PTls13EofCloseNotify6FoldEarly
  exact foldl_le chunks used h

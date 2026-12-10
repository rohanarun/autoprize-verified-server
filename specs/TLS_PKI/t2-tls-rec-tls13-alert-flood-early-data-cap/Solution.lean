-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2091)

import Spec
open Autoprize

theorem accept_le (used chunk : Nat) (h : used ≤ 64) :
    PTls13AlertFlood6AcceptEarly used chunk ≤ 64 := by
  unfold PTls13AlertFlood6AcceptEarly
  split <;> omega

theorem fold_le : ∀ (chunks : List Nat) (used : Nat), used ≤ 64 →
    chunks.foldl PTls13AlertFlood6AcceptEarly used ≤ 64
  | [], used, h => by simpa using h
  | c :: cs, used, h => by
    rw [List.foldl_cons]
    exact fold_le cs _ (accept_le used c h)

theorem solution : Statement := by
  intro chunks used h
  unfold PTls13AlertFlood6FoldEarly
  exact fold_le chunks used h

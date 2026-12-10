-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2148)

import Spec
open Autoprize

theorem accept_le (used chunk : Nat) (h : used ≤ 32768) :
    PTls13RekeyAeadLim6AcceptEarly used chunk ≤ 32768 := by
  unfold PTls13RekeyAeadLim6AcceptEarly
  split <;> omega

theorem fold_le : ∀ (chunks : List Nat) (used : Nat), used ≤ 32768 →
    chunks.foldl PTls13RekeyAeadLim6AcceptEarly used ≤ 32768
  | [], used, h => by simpa using h
  | c :: cs, used, h => by
    rw [List.foldl_cons]
    exact fold_le cs _ (accept_le used c h)

theorem solution : Statement := by
  intro chunks used h
  unfold PTls13RekeyAeadLim6FoldEarly
  exact fold_le chunks used h

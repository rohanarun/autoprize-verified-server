-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2143)

import Spec
open Autoprize

theorem accept_le (used chunk : Nat) (h : used ≤ 65536) :
    PTls13RecSeqno6AcceptEarly used chunk ≤ 65536 := by
  unfold PTls13RecSeqno6AcceptEarly
  split <;> omega

theorem fold_le : ∀ (chunks : List Nat) (used : Nat), used ≤ 65536 →
    chunks.foldl PTls13RecSeqno6AcceptEarly used ≤ 65536
  | [], used, h => by simpa using h
  | c :: cs, used, h => by
    rw [List.foldl_cons]
    exact fold_le cs _ (accept_le used c h)

theorem solution : Statement := by
  intro chunks used h
  unfold PTls13RecSeqno6FoldEarly
  exact fold_le chunks used h

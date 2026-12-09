-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #708)

import Spec

open Autoprize

namespace AutoprizeSolution

theorem insertUnique_len_le (x : Nat) (xs : List Nat) :
    (insertUnique x xs).length ≤ xs.length + 1 := by
  unfold insertUnique
  split <;> (try simp) <;> (try omega)

theorem insertUnique_len_ge (x : Nat) (xs : List Nat) :
    xs.length ≤ (insertUnique x xs).length := by
  unfold insertUnique
  split <;> (try simp) <;> (try omega)

theorem foldl_len_le (scts : List SCT) (acc : List Nat) :
    (scts.foldl (fun acc s => insertUnique s.operatorId acc) acc).length
      ≤ acc.length + scts.length := by
  induction scts generalizing acc with
  | nil => simp
  | cons s rest ih =>
    simp only [List.foldl_cons, List.length_cons]
    have h1 := ih (insertUnique s.operatorId acc)
    have h2 := insertUnique_len_le s.operatorId acc
    omega

theorem foldl_len_ge (scts : List SCT) (acc : List Nat) :
    acc.length
      ≤ (scts.foldl (fun acc s => insertUnique s.operatorId acc) acc).length := by
  induction scts generalizing acc with
  | nil => simp
  | cons s rest ih =>
    simp only [List.foldl_cons]
    have h1 := ih (insertUnique s.operatorId acc)
    have h2 := insertUnique_len_ge s.operatorId acc
    omega

end AutoprizeSolution

open AutoprizeSolution in
theorem solution : Statement := by
  refine ⟨?_, ?_⟩
  · intro scts
    unfold distinctOps
    have h := foldl_len_le scts []
    simp only [List.length_nil, Nat.zero_add] at h
    exact h
  · intro k s1 s2 hq
    unfold meetsQuorum distinctOps at hq ⊢
    rw [List.foldl_append]
    exact Nat.le_trans hq (foldl_len_ge s2 _)

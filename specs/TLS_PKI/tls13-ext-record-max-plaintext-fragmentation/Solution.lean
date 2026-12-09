-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #805)

import Spec
open Autoprize

namespace AutoprizeSol

theorem aux_zero_nil (m : Nat) : splitChunksAux 0 m [] = [] := by
  first | rfl | simp [splitChunksAux]

theorem aux_succ_nil (f m : Nat) : splitChunksAux (f + 1) m [] = [] := by
  first | rfl | simp [splitChunksAux]

theorem aux_zero_cons (m : Nat) (a : UInt8) (t : List UInt8) :
    splitChunksAux 0 m (a :: t) = [a :: t] := by
  first | rfl | simp [splitChunksAux]

theorem aux_step (f m : Nat) (a : UInt8) (t : List UInt8) :
    splitChunksAux (f + 1) m (a :: t) =
      (if (a :: t).length ≤ m then [a :: t]
       else (a :: t).take m :: splitChunksAux f m ((a :: t).drop m)) := by
  first | rfl | simp [splitChunksAux] | rw [splitChunksAux]

theorem flat_aux : ∀ (fuel m : Nat) (xs : List UInt8),
    (splitChunksAux fuel m xs).flatten = xs
  | 0, m, [] => by rw [aux_zero_nil]; rfl
  | 0, m, a :: t => by rw [aux_zero_cons]; simp
  | f + 1, m, [] => by rw [aux_succ_nil]; rfl
  | f + 1, m, a :: t => by
      rw [aux_step]
      by_cases hle : (a :: t).length ≤ m
      · rw [if_pos hle]; simp
      · rw [if_neg hle, List.flatten_cons, flat_aux f m, List.take_append_drop]

theorem len_aux : ∀ (fuel m : Nat) (xs : List UInt8), 0 < m → xs.length ≤ fuel →
    ∀ frag ∈ splitChunksAux fuel m xs, frag.length ≤ m
  | 0, m, [], _, _ => by
      intro frag hfrag
      rw [aux_zero_nil] at hfrag
      simp at hfrag
  | 0, m, a :: t, _, h => by
      simp at h
  | f + 1, m, [], _, _ => by
      intro frag hfrag
      rw [aux_succ_nil] at hfrag
      simp at hfrag
  | f + 1, m, a :: t, hm, h => by
      intro frag hfrag
      rw [aux_step] at hfrag
      by_cases hle : (a :: t).length ≤ m
      · rw [if_pos hle, List.mem_singleton] at hfrag
        subst hfrag
        exact hle
      · rw [if_neg hle, List.mem_cons] at hfrag
        rcases hfrag with hf | hr
        · subst hf
          rw [List.length_take]
          exact Nat.min_le_left _ _
        · apply len_aux f m ((a :: t).drop m) hm _ frag hr
          rw [List.length_drop]
          omega

end AutoprizeSol

theorem solution : Statement := by
  intro xs
  unfold splitTlsRecords
  constructor
  · exact AutoprizeSol.flat_aux _ _ xs
  · exact AutoprizeSol.len_aux _ _ xs (by simp [maxTlsPlaintext]) (Nat.le_refl _)

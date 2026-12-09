-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #505)

import Spec

private theorem countP_add_le (p q : Nat → Bool) :
    ∀ l : List Nat, l.countP p + l.countP q ≤ l.length + l.countP (fun i => p i && q i)
  | [] => by simp
  | x :: xs => by
    have ih := countP_add_le p q xs
    simp only [List.countP_cons, List.length_cons]
    cases p x <;> cases q x <;> simp <;> omega

theorem solution : Autoprize.Statement := by
  intro n q1 q2 hgt
  unfold Autoprize.subsetCount at hgt
  have hle := countP_add_le q1 q2 (List.range n)
  rw [List.length_range] at hle
  have hpos : 0 < (List.range n).countP (fun i => q1 i && q2 i) := by omega
  rcases List.countP_pos_iff.mp hpos with ⟨i, hmem, hpred⟩
  rw [List.mem_range] at hmem
  rw [Bool.and_eq_true] at hpred
  exact ⟨i, hmem, hpred.1, hpred.2⟩

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #506)

import Spec

private theorem countP_add_le (p q : Nat → Bool) :
    ∀ l : List Nat, l.countP p + l.countP q ≤ l.length + l.countP (fun i => p i && q i)
  | [] => by simp
  | x :: xs => by
    have ih := countP_add_le p q xs
    simp only [List.countP_cons, List.length_cons]
    cases p x <;> cases q x <;> simp <;> omega

theorem solution : Autoprize.Statement := by
  intro n r w qr qw hr hw hgt
  unfold Autoprize.countIn at hr hw ⊢
  have hle := countP_add_le qr qw (List.range n)
  rw [List.length_range, hr, hw] at hle
  omega

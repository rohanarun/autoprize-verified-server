-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #445)

import Spec
open Autoprize

theorem nat_max_ge_left (x y : Nat) : x ≤ Nat.max x y := by
  first
    | omega
    | exact Nat.le_max_left x y
    | (unfold Nat.max; first | omega | (split <;> omega) | exact Nat.le_max_left x y)
    | (simp only [Nat.max]; first | omega | (split <;> omega))
    | (rw [Nat.max_def]; split <;> omega)
    | grind [Nat.max]

theorem nat_max_ge_right (x y : Nat) : y ≤ Nat.max x y := by
  first
    | omega
    | exact Nat.le_max_right x y
    | (unfold Nat.max; first | omega | (split <;> omega) | exact Nat.le_max_right x y)
    | (simp only [Nat.max]; first | omega | (split <;> omega))
    | (rw [Nat.max_def]; split <;> omega)
    | grind [Nat.max]

theorem nat_max_le (x y z : Nat) (hx : x ≤ z) (hy : y ≤ z) : Nat.max x y ≤ z := by
  first
    | omega
    | exact Nat.max_le.mpr ⟨hx, hy⟩
    | (unfold Nat.max; first | omega | (split <;> omega) | exact Nat.max_le.mpr ⟨hx, hy⟩)
    | (simp only [Nat.max]; first | omega | (split <;> omega))
    | (rw [Nat.max_def]; split <;> omega)
    | grind [Nat.max]

theorem merge_ge_left (a b : VClock) : vcLe a (mergeVC a b) := by
  intro r
  exact nat_max_ge_left (a r) (b r)

theorem merge_ge_right (a b : VClock) : vcLe b (mergeVC a b) := by
  intro r
  exact nat_max_ge_right (a r) (b r)

theorem merge_least (a b w : VClock) (ha : vcLe a w) (hb : vcLe b w) :
    vcLe (mergeVC a b) w := by
  intro r
  exact nat_max_le (a r) (b r) (w r) (ha r) (hb r)

theorem solution : Statement := by
  intro a b
  exact ⟨merge_ge_left a b, merge_ge_right a b, fun w ha hb => merge_least a b w ha hb⟩

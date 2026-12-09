-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1119)

import Spec
open Autoprize

theorem min_le_l (a b : Nat) : Nat.min a b ≤ a := by
  first | exact Nat.min_le_left a b | (unfold Nat.min; split <;> omega) | (simp only [Nat.min_def]; split <;> omega)
theorem min_le_r (a b : Nat) : Nat.min a b ≤ b := by
  first | exact Nat.min_le_right a b | (unfold Nat.min; split <;> omega) | (simp only [Nat.min_def]; split <;> omega)
theorem max_ge_l (a b : Nat) : a ≤ Nat.max a b := by
  first | exact Nat.le_max_left a b | (unfold Nat.max; split <;> omega) | (simp only [Nat.max_def]; split <;> omega)
theorem max_ge_r (a b : Nat) : b ≤ Nat.max a b := by
  first | exact Nat.le_max_right a b | (unfold Nat.max; split <;> omega) | (simp only [Nat.max_def]; split <;> omega)

theorem inv : ∀ (vs : List Nat) (s : Summary), s.count * s.minVal ≤ s.total → s.total ≤ s.count * s.maxVal →
    (vs.foldl stepSummary s).count * (vs.foldl stepSummary s).minVal ≤ (vs.foldl stepSummary s).total ∧
    (vs.foldl stepSummary s).total ≤ (vs.foldl stepSummary s).count * (vs.foldl stepSummary s).maxVal := by
  intro vs
  induction vs with
  | nil => intro s h1 h2; exact ⟨h1, h2⟩
  | cons v vs ih =>
    intro s h1 h2
    simp only [List.foldl_cons]
    apply ih
    · simp only [stepSummary, Nat.succ_mul]
      have a1 := Nat.mul_le_mul (Nat.le_refl s.count) (min_le_l s.minVal v)
      have a2 := min_le_r s.minVal v
      omega
    · simp only [stepSummary, Nat.succ_mul]
      have a1 := Nat.mul_le_mul (Nat.le_refl s.count) (max_ge_l s.maxVal v)
      have a2 := max_ge_r s.maxVal v
      omega

theorem solution : Autoprize.Statement := by
  intro v0 vs
  simp only [runSummary]
  exact inv vs _ (by simp) (by simp)

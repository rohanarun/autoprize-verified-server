-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #734)

import Spec
open Autoprize

theorem tbNatMin_def (a b : Nat) : Nat.min a b = if a ≤ b then a else b := rfl

theorem tbApply_eq (cap : Nat) (rs : List Nat) :
    ∀ cur, cur ≤ cap → applyRefills cap cur rs = Nat.min cap (cur + sumNats rs) := by
  induction rs with
  | nil => intro cur h; simp only [applyRefills, sumNats]; rw [tbNatMin_def]; split <;> omega
  | cons r rs ih =>
    intro cur h
    simp only [applyRefills, sumNats]
    have hm : Nat.min cap (cur + r) ≤ cap := by rw [tbNatMin_def]; split <;> omega
    rw [ih _ hm]
    simp only [tbNatMin_def]
    split <;> split <;> split <;> omega

theorem solution : Statement := by
  intro cap init rs h
  rw [tbApply_eq cap rs init h]
  refine ⟨rfl, ?_, ?_⟩ <;> (rw [tbNatMin_def]; split <;> omega)

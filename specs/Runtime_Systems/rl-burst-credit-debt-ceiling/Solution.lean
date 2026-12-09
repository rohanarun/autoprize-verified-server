-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1187)

import Spec
open Autoprize

theorem nm (a b : Nat) : Nat.min a b = min a b := rfl

theorem step_inv (s : CreditState) (op : CreditOp) (h1 : s.debt ≤ s.maxDebt)
    (h2 : s.credits + s.totalConsumed = s.debt + s.totalRefilled) :
    (stepCredit s op).maxDebt = s.maxDebt ∧ (stepCredit s op).debt ≤ (stepCredit s op).maxDebt ∧
    (stepCredit s op).credits + (stepCredit s op).totalConsumed =
      (stepCredit s op).debt + (stepCredit s op).totalRefilled := by
  cases op with
  | consume c =>
    simp only [stepCredit]
    by_cases hc : c ≤ s.credits
    · rw [if_pos hc]; dsimp only; omega
    · rw [if_neg hc]
      by_cases hd : s.debt + (c - s.credits) ≤ s.maxDebt
      · rw [if_pos hd]; dsimp only; omega
      · rw [if_neg hd]; omega
  | refill r =>
    simp only [stepCredit, nm, true_and]
    omega

theorem fold_inv : ∀ (ops : List CreditOp) (s : CreditState), s.debt ≤ s.maxDebt →
    s.credits + s.totalConsumed = s.debt + s.totalRefilled →
    (ops.foldl stepCredit s).maxDebt = s.maxDebt ∧ (ops.foldl stepCredit s).debt ≤ (ops.foldl stepCredit s).maxDebt ∧
    (ops.foldl stepCredit s).credits + (ops.foldl stepCredit s).totalConsumed =
      (ops.foldl stepCredit s).debt + (ops.foldl stepCredit s).totalRefilled := by
  intro ops
  induction ops with
  | nil => intro s h1 h2; exact ⟨rfl, h1, h2⟩
  | cons op ops ih =>
    intro s h1 h2
    simp only [List.foldl_cons]
    have ⟨e, a, b⟩ := step_inv s op h1 h2
    have ⟨e', a', b'⟩ := ih _ a b
    exact ⟨e'.trans e, a', b'⟩

theorem solution : Autoprize.Statement := by
  intro maxDebt ops
  dsimp only
  unfold runCredit
  have ⟨e, a, b⟩ := fold_inv ops
    { maxDebt := maxDebt, credits := 0, debt := 0, totalConsumed := 0, totalRefilled := 0 } (Nat.zero_le _) rfl
  dsimp only at e
  rw [e] at a
  exact ⟨a, b⟩

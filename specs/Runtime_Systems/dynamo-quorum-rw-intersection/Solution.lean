-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: thijsmissiaen (proof #153)

import Spec

namespace AutoprizeSolution

private theorem countFin_sum_le (n : Nat) (qR qW : Fin n → Bool)
    (h : ∀ i : Fin n, ¬ (qR i = true ∧ qW i = true)) :
    Autoprize.countFin n qR + Autoprize.countFin n qW ≤ n := by
  induction n with
  | zero => simp [Autoprize.countFin]
  | succ n ih =>
    simp only [Autoprize.countFin]
    have h_last := h ⟨n, Nat.lt_succ_self n⟩
    have h_prev : ∀ i : Fin n,
        ¬ (qR ⟨i.1, Nat.lt_succ_of_lt i.2⟩ = true ∧ qW ⟨i.1, Nat.lt_succ_of_lt i.2⟩ = true) :=
      fun i => h ⟨i.1, Nat.lt_succ_of_lt i.2⟩
    have h_ih := ih _ _ h_prev
    cases hr : qR ⟨n, Nat.lt_succ_self n⟩ <;> cases hw : qW ⟨n, Nat.lt_succ_self n⟩
    · simp; omega
    · simp; omega
    · simp; omega
    · exfalso; exact h_last ⟨hr, hw⟩

end AutoprizeSolution

theorem solution : Autoprize.Statement := by
  intro n r w qR qW hrw hr hw
  apply Classical.byContradiction
  intro hnot
  have hdisj : ∀ i : Fin n, ¬ (qR i = true ∧ qW i = true) :=
    fun i hi => hnot ⟨i, hi⟩
  have hsum := AutoprizeSolution.countFin_sum_le n qR qW hdisj
  omega

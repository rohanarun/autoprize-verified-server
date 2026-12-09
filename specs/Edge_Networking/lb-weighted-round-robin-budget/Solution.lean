-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1155)

import Spec
open Autoprize

theorem tc_add : ∀ bs : List Backend, totalCur (addWeights bs) = totalCur bs + totalEff bs := by
  intro bs
  induction bs with
  | nil => simp [totalCur, totalEff, addWeights]
  | cons b rest ih =>
    simp only [totalCur, totalEff, addWeights, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem tc_sub (t : Int) : ∀ (l : List Backend) (i : Nat), i < l.length →
    totalCur (subAt t i l) = totalCur l - t := by
  intro l
  induction l with
  | nil => intro i h; simp at h
  | cons b rest ih =>
    intro i h
    cases i with
    | zero =>
      simp only [subAt, totalCur, List.map_cons, List.sum_cons]
      omega
    | succ i =>
      have := ih i (by simp at h; omega)
      simp only [subAt, totalCur, List.map_cons, List.sum_cons] at this ⊢
      omega

theorem solution : Autoprize.Statement := by
  intro bs i hi h0
  unfold swrrStep
  rw [tc_sub _ _ _ (by simp [addWeights]; exact hi), tc_add, h0]
  omega

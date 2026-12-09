-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1197)

import Spec
open Autoprize

def G (s : ThreeTierState) : Prop :=
  s.epUsed ≤ s.epCap ∧ s.userUsed ≤ s.userCap ∧ s.tenantUsed ≤ s.tenantCap ∧
  s.epUsed ≤ s.userUsed ∧ s.userUsed ≤ s.tenantUsed

theorem step_inv (s : ThreeTierState) (op : TierCharge) (h : G s) :
    G (stepThreeTier s op) ∧ (stepThreeTier s op).epCap = s.epCap ∧
    (stepThreeTier s op).userCap = s.userCap ∧ (stepThreeTier s op).tenantCap = s.tenantCap := by
  unfold G at h ⊢
  cases op with
  | endpoint w =>
    simp only [stepThreeTier]
    split
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      dsimp only
      omega
    · omega
  | otherUserEndpoint w =>
    simp only [stepThreeTier]
    split
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      dsimp only
      omega
    · omega
  | otherTenantUser w =>
    simp only [stepThreeTier]
    split
    · rename_i hc
      try simp only [decide_eq_true_eq] at hc
      dsimp only
      omega
    · omega

theorem fold_inv : ∀ (ops : List TierCharge) (s : ThreeTierState), G s →
    G (ops.foldl stepThreeTier s) ∧ (ops.foldl stepThreeTier s).epCap = s.epCap ∧
    (ops.foldl stepThreeTier s).userCap = s.userCap ∧ (ops.foldl stepThreeTier s).tenantCap = s.tenantCap := by
  intro ops
  induction ops with
  | nil => intro s h; exact ⟨h, rfl, rfl, rfl⟩
  | cons op ops ih =>
    intro s h
    simp only [List.foldl_cons]
    have ⟨h1, e1, e2, e3⟩ := step_inv s op h
    have ⟨h2, f1, f2, f3⟩ := ih _ h1
    exact ⟨h2, f1.trans e1, f2.trans e2, f3.trans e3⟩

theorem solution : Autoprize.Statement := by
  intro epC uC tC ops
  dsimp only
  unfold runThreeTier
  have ⟨h, e1, e2, e3⟩ := fold_inv ops
    { epCap := epC, userCap := uC, tenantCap := tC, epUsed := 0, userUsed := 0, tenantUsed := 0 }
    (by unfold G; dsimp only; omega)
  unfold G at h
  dsimp only at e1 e2 e3
  omega

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1188)

import Spec
open Autoprize

theorem step_inv (s : QuotaState) (req : TenantId × Nat)
    (h : s.globalUsed ≤ s.globalCap ∧ s.usedA ≤ s.capA ∧ s.usedB ≤ s.capB ∧ s.usedA + s.usedB = s.globalUsed) :
    let r := stepQuota s req
    (r.globalUsed ≤ r.globalCap ∧ r.usedA ≤ r.capA ∧ r.usedB ≤ r.capB ∧ r.usedA + r.usedB = r.globalUsed) ∧
    r.globalCap = s.globalCap ∧ r.capA = s.capA ∧ r.capB = s.capB := by
  rcases req with ⟨t, c⟩
  cases t with
  | A =>
    simp only [stepQuota]
    split
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      dsimp only
      omega
    · omega
  | B =>
    simp only [stepQuota]
    split
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      dsimp only
      omega
    · omega

theorem fold_inv : ∀ (reqs : List (TenantId × Nat)) (s : QuotaState),
    (s.globalUsed ≤ s.globalCap ∧ s.usedA ≤ s.capA ∧ s.usedB ≤ s.capB ∧ s.usedA + s.usedB = s.globalUsed) →
    let r := reqs.foldl stepQuota s
    (r.globalUsed ≤ r.globalCap ∧ r.usedA ≤ r.capA ∧ r.usedB ≤ r.capB ∧ r.usedA + r.usedB = r.globalUsed) ∧
    r.globalCap = s.globalCap ∧ r.capA = s.capA ∧ r.capB = s.capB := by
  intro reqs
  induction reqs with
  | nil => intro s h; exact ⟨h, rfl, rfl, rfl⟩
  | cons q qs ih =>
    intro s h
    simp only [List.foldl_cons]
    have ⟨h1, e1, e2, e3⟩ := step_inv s q h
    have ⟨h2, f1, f2, f3⟩ := ih (stepQuota s q) h1
    exact ⟨h2, f1.trans e1, f2.trans e2, f3.trans e3⟩

theorem solution : Autoprize.Statement := by
  intro gCap cA cB reqs
  dsimp only
  unfold runQuota
  have ⟨h, e1, e2, e3⟩ := fold_inv reqs
    { globalCap := gCap, capA := cA, capB := cB, globalUsed := 0, usedA := 0, usedB := 0 } (by simp)
  dsimp only at h e1 e2 e3
  omega

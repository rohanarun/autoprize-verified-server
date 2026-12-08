-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #264)

import Spec
open Autoprize

theorem pick_cons_ne (s : H2Stream) (rest : List H2Stream) : pickUrgent (s :: rest) ≠ none := by
  simp only [pickUrgent]
  split
  · simp
  · split <;> simp

theorem pick_none_iff (q : List H2Stream) : pickUrgent q = none ↔ q = [] := by
  cases q with
  | nil => simp [pickUrgent]
  | cons s rest => simp [pick_cons_ne]

theorem pick_some (q : List H2Stream) : ∀ s, pickUrgent q = some s →
    s ∈ q ∧ ∀ s' ∈ q, s.urgency ≤ s'.urgency := by
  induction q with
  | nil => intro s h; simp [pickUrgent] at h
  | cons t rest ih =>
    intro s h
    cases hr : pickUrgent rest with
    | none =>
      have hrest : rest = [] := (pick_none_iff rest).mp hr
      subst hrest
      simp [pickUrgent] at h
      subst h
      simp
    | some best =>
      have ⟨hbm, hbmin⟩ := ih best hr
      simp only [pickUrgent, hr] at h
      split at h
      · rename_i hle
        simp at h
        subst h
        refine ⟨by simp, ?_⟩
        intro s' hs'
        simp at hs'
        rcases hs' with rfl | hs'
        · exact Nat.le_refl _
        · exact Nat.le_trans hle (hbmin s' hs')
      · rename_i hle
        simp at h
        subst h
        refine ⟨by simp [hbm], ?_⟩
        intro s' hs'
        simp at hs'
        rcases hs' with rfl | hs'
        · omega
        · exact hbmin s' hs'

theorem solution : Autoprize.Statement := by
  refine ⟨pick_none_iff, ?_⟩
  intro q hq
  cases h : pickUrgent q with
  | none => exact absurd ((pick_none_iff q).mp h) hq
  | some s => exact ⟨s, rfl, pick_some q s h⟩

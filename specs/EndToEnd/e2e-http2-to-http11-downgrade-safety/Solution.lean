-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1009)

import Spec

namespace Autoprize

theorem safeByte_iff (b : Nat) : isSafeByte b = true ↔ b ≠ 0 ∧ b ≠ 10 ∧ b ≠ 13 := by
  constructor
  · intro h
    dsimp only [isSafeByte] at h
    rw [Bool.and_eq_true, Bool.and_eq_true] at h
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    exact ⟨bne_iff_ne.mp h1, bne_iff_ne.mp h2, bne_iff_ne.mp h3⟩
  · intro h
    obtain ⟨h1, h2, h3⟩ := h
    dsimp only [isSafeByte]
    rw [Bool.and_eq_true, Bool.and_eq_true]
    exact ⟨⟨bne_iff_ne.mpr h1, bne_iff_ne.mpr h2⟩, bne_iff_ne.mpr h3⟩

theorem all_safe_iff (hs : List (List Nat × List Nat)) :
    hs.all isSafeField = true ↔
      ∀ kv ∈ hs, (∀ b ∈ kv.1, b ≠ 0 ∧ b ≠ 10 ∧ b ≠ 13) ∧
        (∀ b ∈ kv.2, b ≠ 0 ∧ b ≠ 10 ∧ b ≠ 13) := by
  rw [List.all_eq_true]
  constructor
  · intro h kv hkv
    have hf := h kv hkv
    dsimp only [isSafeField] at hf
    rw [Bool.and_eq_true] at hf
    exact ⟨fun b hb => (safeByte_iff b).mp ((List.all_eq_true.mp hf.1) b hb),
      fun b hb => (safeByte_iff b).mp ((List.all_eq_true.mp hf.2) b hb)⟩
  · intro h kv hkv
    have hkv' := h kv hkv
    dsimp only [isSafeField]
    rw [Bool.and_eq_true]
    exact ⟨List.all_eq_true.mpr (fun b hb => (safeByte_iff b).mpr (hkv'.1 b hb)),
      List.all_eq_true.mpr (fun b hb => (safeByte_iff b).mpr (hkv'.2 b hb))⟩

end Autoprize

theorem solution : Autoprize.Statement := by
  intro hs
  constructor
  · dsimp only [Autoprize.translateH2ToH1]
    by_cases h : hs.all Autoprize.isSafeField = true
    · rw [if_pos h]
      constructor
      · intro _; exact (Autoprize.all_safe_iff hs).mp h
      · intro _; rfl
    · rw [if_neg h]
      constructor
      · intro hc; cases hc
      · intro hall; exact absurd ((Autoprize.all_safe_iff hs).mpr hall) h
  · intro out h
    dsimp only [Autoprize.translateH2ToH1] at h
    by_cases hc : hs.all Autoprize.isSafeField = true
    · rw [if_pos hc] at h
      injection h with hinj
      exact hinj.symm
    · rw [if_neg hc] at h
      cases h

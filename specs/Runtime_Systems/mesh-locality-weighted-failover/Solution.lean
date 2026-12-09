-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #780)

import Spec
open Autoprize

theorem mlwf_aux : ∀ (caps : List Nat) (idx k : Nat), selectTierAux idx caps = some k →
    idx ≤ k ∧ ∃ cap : Nat, caps[k - idx]? = some cap ∧ 0 < cap ∧
      ∀ j : Nat, j < k - idx → caps[j]? = some 0 := by
  intro caps
  induction caps with
  | nil => intro idx k h; simp [selectTierAux] at h
  | cons c rest ih =>
    intro idx k h
    simp only [selectTierAux] at h
    split at h
    · cases h
      refine ⟨Nat.le_refl _, c, by simp, by assumption, ?_⟩
      intro j hj; omega
    · have hc : c = 0 := by omega
      obtain ⟨hle, cap, h1, h2, h3⟩ := ih (idx + 1) k h
      refine ⟨by omega, cap, ?_, h2, ?_⟩
      · have : k - idx = (k - (idx + 1)) + 1 := by omega
        rw [this]; simpa using h1
      · intro j hj
        cases j with
        | zero => simp [hc]
        | succ j' =>
          have := h3 j' (by omega)
          simpa using this

theorem solution : Statement := by
  refine ⟨?_, ?_⟩
  · intro c0 rest h
    simp [selectTier, selectTierAux, h]
  · intro caps k h
    obtain ⟨_, cap, h1, h2, h3⟩ := mlwf_aux caps 0 k h
    exact ⟨cap, by simpa using h1, h2, fun j hj => h3 j (by omega)⟩

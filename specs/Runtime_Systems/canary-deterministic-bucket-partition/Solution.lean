-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #779)

import Spec
open Autoprize

theorem pickBucketAux_spec : ∀ (ws : List Nat) (idx b : Nat), b < sumWeights ws →
    ∃ i w : Nat, pickBucketAux idx b ws = some (idx + i) ∧ i < ws.length ∧ ws[i]? = some w ∧ 0 < w := by
  intro ws
  induction ws with
  | nil => intro idx b h; simp [sumWeights] at h
  | cons w ws ih =>
    intro idx b h
    simp only [sumWeights] at h
    by_cases hb : b < w
    · refine ⟨0, w, ?_, ?_, ?_, ?_⟩
      · simp [pickBucketAux, hb]
      · simp
      · simp
      · omega
    · have h2 : b - w < sumWeights ws := by omega
      obtain ⟨i, w', h1, h3, h4, h5⟩ := ih (idx + 1) (b - w) h2
      refine ⟨i + 1, w', ?_, ?_, ?_, h5⟩
      · simp only [pickBucketAux, hb, if_false, ite_false]
        rw [h1]; congr 1; omega
      · simp; omega
      · simpa using h4

theorem solution : Statement := by
  intro ws b h
  obtain ⟨i, w, h1, h2, h3, h4⟩ := pickBucketAux_spec ws 0 b h
  exact ⟨i, w, by simpa [pickBucket] using h1, h2, h3, h4⟩

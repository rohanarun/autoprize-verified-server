-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2160)

import Spec
open Autoprize

theorem clamp_lower (v lo hi : Nat) (h : lo ≤ hi) :
    lo ≤ PDtls13SeqnoReconstruct8Clamp v lo hi := by
  unfold PDtls13SeqnoReconstruct8Clamp
  first
    | omega
    | exact Nat.le_min.mpr ⟨h, Nat.le_max_left lo v⟩
    | (simp only [Nat.min_def, Nat.max_def]; split <;> split <;> omega)

theorem clamp_upper (v lo hi : Nat) :
    PDtls13SeqnoReconstruct8Clamp v lo hi ≤ hi := by
  unfold PDtls13SeqnoReconstruct8Clamp
  first
    | omega
    | exact Nat.min_le_left hi (max lo v)
    | (simp only [Nat.min_def, Nat.max_def]; split <;> split <;> omega)

theorem solution : Statement := by
  intro v lo hi h
  exact ⟨clamp_lower v lo hi h, clamp_upper v lo hi⟩

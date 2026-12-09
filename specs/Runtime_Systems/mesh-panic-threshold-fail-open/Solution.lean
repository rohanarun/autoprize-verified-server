-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #718)

import Spec
open Autoprize

theorem solution : Statement := by
  intro total healthy pt hle htot hpt
  unfold effectivePoolSize
  have hpos : 0 < total * pt := Nat.mul_pos htot hpt
  split
  · exact ⟨htot, Nat.le_refl _⟩
  · rename_i h
    refine ⟨?_, hle⟩
    cases healthy with
    | zero => exact absurd (by simpa using hpos) h
    | succ n => exact Nat.succ_pos n

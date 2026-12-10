-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1803)

import Spec
open Autoprize

theorem block_size_eq (kLen ivLen hpLen : Nat) :
    PTls13ResumptionSecret9BlockSize kLen ivLen hpLen = kLen + ivLen + hpLen := rfl

theorem solution : Statement := by
  intro kLen ivLen hpLen total h
  rw [block_size_eq] at h
  refine ⟨?_, ?_, ?_⟩ <;> omega

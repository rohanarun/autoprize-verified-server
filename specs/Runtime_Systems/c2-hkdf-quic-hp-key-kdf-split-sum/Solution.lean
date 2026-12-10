-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1646)

import Spec
open Autoprize

theorem blockSize_eq (kLen ivLen hpLen : Nat) :
    PQuicHpKey9BlockSize kLen ivLen hpLen = kLen + ivLen + hpLen := rfl

theorem partition_bounds (kLen ivLen hpLen total : Nat)
    (h : kLen + ivLen + hpLen ≤ total) :
    kLen ≤ total ∧ kLen + ivLen ≤ total ∧ kLen + ivLen + hpLen ≤ total := by
  refine ⟨?_, ?_, ?_⟩ <;> omega

theorem solution : Statement := by
  intro kLen ivLen hpLen total h
  rw [blockSize_eq] at h
  exact partition_bounds kLen ivLen hpLen total h

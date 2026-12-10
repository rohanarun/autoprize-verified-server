-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1584)

import Spec
open Autoprize

theorem block_le (kLen ivLen hpLen total : Nat)
    (h : PQuicInitialSalt9BlockSize kLen ivLen hpLen ≤ total) :
    kLen + ivLen + hpLen ≤ total := by
  unfold PQuicInitialSalt9BlockSize at h
  exact h

theorem solution : Statement := by
  intro kLen ivLen hpLen total h
  have h' := block_le kLen ivLen hpLen total h
  refine ⟨?_, ?_, ?_⟩
  · omega
  · omega
  · exact h'

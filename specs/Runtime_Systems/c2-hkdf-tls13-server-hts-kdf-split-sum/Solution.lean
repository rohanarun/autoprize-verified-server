-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1820)

import Spec
open Autoprize

theorem block_le (kLen ivLen hpLen total : Nat)
    (h : PTls13ServerHts9BlockSize kLen ivLen hpLen ≤ total) :
    kLen + ivLen + hpLen ≤ total := by
  unfold PTls13ServerHts9BlockSize at h
  exact h

theorem solution : Statement := by
  intro kLen ivLen hpLen total h
  have h1 : kLen + ivLen + hpLen ≤ total := block_le kLen ivLen hpLen total h
  refine ⟨?_, ?_, ?_⟩
  · omega
  · omega
  · exact h1

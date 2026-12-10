-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1625)

import Spec
open Autoprize

theorem block_bounds (kLen ivLen hpLen total : Nat)
    (h : kLen + ivLen + hpLen ≤ total) :
    kLen ≤ total ∧ kLen + ivLen ≤ total ∧ kLen + ivLen + hpLen ≤ total := by
  refine ⟨?_, ?_, ?_⟩ <;> omega

theorem solution : Statement := by
  intro kLen ivLen hpLen total h
  unfold PTls13HandshakeSecret9BlockSize at h
  exact block_bounds kLen ivLen hpLen total h

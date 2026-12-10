-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1767)

import Spec
open Autoprize

theorem block_le_imp_key_le (kLen ivLen hpLen total : Nat)
    (h : kLen + ivLen + hpLen ≤ total) : kLen ≤ total := by
  omega

theorem block_le_imp_key_iv_le (kLen ivLen hpLen total : Nat)
    (h : kLen + ivLen + hpLen ≤ total) : kLen + ivLen ≤ total := by
  omega

theorem solution : Statement := by
  intro kLen ivLen hpLen total h
  unfold PTls13MasterSecret9BlockSize at h
  exact ⟨block_le_imp_key_le kLen ivLen hpLen total h,
         block_le_imp_key_iv_le kLen ivLen hpLen total h,
         h⟩

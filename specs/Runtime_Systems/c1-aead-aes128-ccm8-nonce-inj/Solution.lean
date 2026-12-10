-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1331)

import Spec
open Autoprize

theorem nonce_add_cancel (iv s1 s2 : Nat) (h : iv * 3073 + s1 = iv * 3073 + s2) : s1 = s2 := by
  omega

theorem solution : Statement := by
  intro iv s1 s2 _ _ h
  unfold PAes128Ccm80Nonce at h
  exact nonce_add_cancel iv s1 s2 h

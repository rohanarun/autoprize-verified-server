-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1258)

import Spec
open Autoprize

theorem nonce_add_cancel (iv s1 s2 : Nat)
    (h : iv * 3841 + s1 = iv * 3841 + s2) : s1 = s2 := by
  omega

theorem solution : Statement := by
  intro iv s1 s2 _ _ h
  unfold PDeoxysIi2560Nonce at h
  exact nonce_add_cancel iv s1 s2 h

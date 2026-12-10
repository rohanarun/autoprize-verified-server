-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1349)

import Spec
open Autoprize

theorem nonce_add_cancel (iv s1 s2 : Nat)
    (h : PAscon128a0Nonce iv s1 = PAscon128a0Nonce iv s2) : s1 = s2 := by
  unfold PAscon128a0Nonce at h
  omega

theorem solution : Statement := by
  intro iv s1 s2 _ _ h
  exact nonce_add_cancel iv s1 s2 h

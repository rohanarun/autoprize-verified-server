-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1354)

import Spec
open Autoprize

theorem nonce_inj (iv s1 s2 : Nat)
    (h : PKmEnvelopeAead0Nonce iv s1 = PKmEnvelopeAead0Nonce iv s2) : s1 = s2 := by
  unfold PKmEnvelopeAead0Nonce at h
  omega

theorem solution : Statement := by
  intro iv s1 s2 _ _ h
  exact nonce_inj iv s1 s2 h

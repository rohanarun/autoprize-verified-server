-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2074)

import Spec
open Autoprize

theorem forward_some_eq (t t' : Nat) (h : PDtls13KeyupdateAck3Forward t = some t') :
    t > 1 ∧ t' = t - 1 := by
  unfold PDtls13KeyupdateAck3Forward at h
  by_cases hc : t > 1
  · rw [if_pos hc] at h
    have h2 := Option.some.inj h
    exact ⟨hc, h2.symm⟩
  · rw [if_neg hc] at h
    cases h

theorem solution : Statement := by
  intro t t' h
  have ⟨h1, h2⟩ := forward_some_eq t t' h
  subst h2
  omega

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #899)

import Spec
open Autoprize

theorem step_inv (s1 s2 : RtoState) (h : RtoStep s1 s2)
    (h1 : s1.rto ≤ s1.maxRto) (h2 : s1.ambiguousSamples = 0) :
    s2.rto ≤ s2.maxRto ∧ s2.maxRto = s1.maxRto ∧ s2.ambiguousSamples = 0 := by
  cases h with
  | onTimeout => exact ⟨Nat.min_le_left _ _, rfl, h2⟩
  | onFreshAck _ _ hCap => exact ⟨hCap, rfl, h2⟩
  | onRetransAck => exact ⟨h1, rfl, h2⟩

theorem reach_inv (s0 s1 : RtoState) (h : RtoReach s0 s1) :
    s0.rto ≤ s0.maxRto → s0.ambiguousSamples = 0 →
    s1.rto ≤ s1.maxRto ∧ s1.maxRto = s0.maxRto ∧ s1.ambiguousSamples = 0 := by
  induction h with
  | refl s => intro h1 h2; exact ⟨h1, rfl, h2⟩
  | step hs _ ih =>
    intro h1 h2
    obtain ⟨a, b, c⟩ := step_inv _ _ hs h1 h2
    obtain ⟨d, e, f⟩ := ih a c
    exact ⟨d, e.trans b, f⟩

theorem step_srtt (s1 s2 : RtoState) (h : RtoStep s1 s2) :
    s2.srtt ≠ s1.srtt → s2.retries = 0 := by
  cases h with
  | onTimeout => intro hne; exact absurd rfl hne
  | onFreshAck => intro _; rfl
  | onRetransAck => intro _; rfl

theorem solution : Statement :=
  ⟨fun s0 s1 h1 h2 hr => reach_inv s0 s1 hr h1 h2,
   fun s1 s2 hs _ hne => step_srtt s1 s2 hs hne⟩

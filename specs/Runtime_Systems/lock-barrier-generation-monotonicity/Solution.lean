-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #514)

import Spec
open Autoprize

namespace BarrierProof

theorem step_inv (n : Nat) {s t : BarrierState} (h : BarrierStep s t)
    (h1 : s.parties = n) (h2 : s.arrived < n)
    (h3 : s.totalArrivals = s.generation * n + s.arrived) :
    t.parties = n ∧ t.arrived < n ∧ t.totalArrivals = t.generation * n + t.arrived := by
  cases h with
  | arriveWait hLt =>
    refine ⟨?_, ?_, ?_⟩
    · show s.parties = n
      exact h1
    · show s.arrived + 1 < n
      omega
    · show s.totalArrivals + 1 = s.generation * n + (s.arrived + 1)
      omega
  | arriveRelease hEq =>
    refine ⟨?_, ?_, ?_⟩
    · show s.parties = n
      exact h1
    · show 0 < n
      omega
    · show s.totalArrivals + 1 = (s.generation + 1) * n + 0
      rw [Nat.add_mul, Nat.one_mul]
      omega

theorem reach_inv (n : Nat) (hn : n > 0) {s t : BarrierState} (h : BarrierReach s t) :
    s = ⟨n, 0, 0, 0⟩ →
    t.parties = n ∧ t.arrived < n ∧ t.totalArrivals = t.generation * n + t.arrived := by
  induction h with
  | refl =>
    intro hs
    subst hs
    refine ⟨?_, ?_, ?_⟩
    · show n = n
      rfl
    · show 0 < n
      exact hn
    · show 0 = 0 * n + 0
      simp
  | step _ hstep ih =>
    intro hs
    obtain ⟨h1, h2, h3⟩ := ih hs
    exact step_inv n hstep h1 h2 h3

end BarrierProof

theorem solution : Statement := by
  intro n s hn hr
  exact BarrierProof.reach_inv n hn hr rfl

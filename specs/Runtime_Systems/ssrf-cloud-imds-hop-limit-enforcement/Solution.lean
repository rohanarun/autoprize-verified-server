-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #856)

import Spec
open Autoprize

theorem remaining_one_zero (hops : Nat) (h : 1 ≤ hops) : remainingTtl 1 hops = 0 := by
  unfold remainingTtl
  omega

theorem part1 : ∀ (isPut hasTtlHdr : Bool) (proxyHops : Nat),
    1 ≤ proxyHops → imdsTokenDelivered isPut hasTtlHdr 1 proxyHops = false := by
  intro isPut hasTtlHdr proxyHops h
  have hz : remainingTtl 1 proxyHops = 0 := remaining_one_zero proxyHops h
  unfold imdsTokenDelivered
  rw [hz]
  cases isPut <;> cases hasTtlHdr <;> decide

theorem part2 : ∀ (hasTtlHdr : Bool) (lim hops : Nat),
    imdsTokenDelivered false hasTtlHdr lim hops = false := by
  intro hasTtlHdr lim hops
  unfold imdsTokenDelivered
  simp

theorem part3 : imdsTokenDelivered true true 1 0 = true := by
  unfold imdsTokenDelivered remainingTtl
  decide

theorem solution : Statement := by
  unfold Statement
  exact ⟨part1, part2, part3⟩

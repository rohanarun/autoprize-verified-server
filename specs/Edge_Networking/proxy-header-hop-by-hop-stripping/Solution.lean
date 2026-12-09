-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #836)

import Spec
open Autoprize

theorem solution : Statement := by
  intro c hdrs h
  unfold stripHopByHop
  rw [List.mem_filter]
  cases hs : isStandardHopByHop h.name <;> by_cases hm : h.name ∈ c <;> simp [isHopByHop, hs, hm]

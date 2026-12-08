-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #299)

import Spec
open Autoprize

theorem accept_sound (overTls : Bool) (c : Cookie) (h : acceptCookie overTls c = true) :
    (c.isHostPrefixed = true ->
      overTls = true ∧ c.secureAttr = true ∧ c.hasDomainAttr = false ∧ c.isRootPath = true) ∧
    (c.secureAttr = true -> overTls = true) := by
  revert h
  obtain ⟨a, b, d, e⟩ := c
  cases overTls <;> cases a <;> cases b <;> cases d <;> cases e <;> decide

theorem solution : Statement := by
  intro overTls cs c h
  simp only [filterJar, List.mem_filter] at h
  exact accept_sound overTls c h.2

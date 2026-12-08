-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #127)

import Spec
open Autoprize

theorem evalFilter_archFalse (denylist : List Nat) (nr : Nat) :
    evalFilter false denylist nr = .kill := by
  simp [evalFilter]

theorem evalFilter_archTrue_mem (denylist : List Nat) (nr : Nat) (h : nr ∈ denylist) :
    evalFilter true denylist nr = .eperm := by
  simp [evalFilter, h]

theorem evalFilter_archTrue_notMem (denylist : List Nat) (nr : Nat) (h : nr ∉ denylist) :
    evalFilter true denylist nr = .allow := by
  simp [evalFilter, h]

theorem kill_ne_allow : (Action.kill ≠ Action.allow) := by
  intro h
  cases h

theorem eperm_ne_allow : (Action.eperm ≠ Action.allow) := by
  intro h
  cases h

theorem solution : Statement := by
  intro archOk denylist nr
  refine ⟨?_, ?_, ?_⟩
  · intro h
    subst h
    exact evalFilter_archFalse denylist nr
  · intro h
    cases archOk with
    | false =>
      rw [evalFilter_archFalse]
      exact kill_ne_allow
    | true =>
      rw [evalFilter_archTrue_mem denylist nr h]
      exact eperm_ne_allow
  · intro h
    cases archOk with
    | false =>
      rw [evalFilter_archFalse] at h
      exact absurd h kill_ne_allow
    | true =>
      by_cases hm : nr ∈ denylist
      · rw [evalFilter_archTrue_mem denylist nr hm] at h
        exact absurd h eperm_ne_allow
      · exact ⟨rfl, hm⟩

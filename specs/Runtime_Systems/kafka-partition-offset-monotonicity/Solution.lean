-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #147)

import Spec
open Autoprize

theorem inv_step (s s' : State) (hs : s.consumerOff ≤ s.hwm ∧ s.hwm ≤ s.log.length)
    (h : Step s s') : s'.consumerOff ≤ s'.hwm ∧ s'.hwm ≤ s'.log.length := by
  obtain ⟨hs1, hs2⟩ := hs
  cases h <;>
    (refine ⟨?_, ?_⟩ <;> (try dsimp only) <;>
      (try simp only [List.length_append, List.length_singleton, List.length_cons, List.length_nil]) <;>
      omega)

theorem inv_reach (s : State) (h : Reachable s) :
    s.consumerOff ≤ s.hwm ∧ s.hwm ≤ s.log.length := by
  induction h with
  | init => exact ⟨Nat.le_refl _, Nat.le_refl _⟩
  | step _ hst ih => exact inv_step _ _ ih hst

theorem step_prefix (a b : State) (h : Step a b) : ∃ t, b.log = a.log ++ t := by
  cases h
  · exact ⟨_, rfl⟩
  · exact ⟨[], (List.append_nil _).symm⟩
  · exact ⟨[], (List.append_nil _).symm⟩

theorem multi_prefix (a c : State) (h : MultiStep a c) : ∃ t, c.log = a.log ++ t := by
  induction h with
  | refl s => exact ⟨[], (List.append_nil _).symm⟩
  | step hab _ ih =>
    obtain ⟨t1, h1⟩ := step_prefix _ _ hab
    obtain ⟨t2, h2⟩ := ih
    exact ⟨t1 ++ t2, by rw [h2, h1, List.append_assoc]⟩

theorem getElem?_append_some (l t : List Nat) (off v : Nat) (h : l[off]? = some v) :
    (l ++ t)[off]? = some v := by
  induction l generalizing off with
  | nil => simp at h
  | cons x xs ih =>
    cases off with
    | zero =>
      rw [List.cons_append, List.getElem?_cons_zero]
      rw [List.getElem?_cons_zero] at h
      exact h
    | succ n =>
      rw [List.cons_append, List.getElem?_cons_succ]
      rw [List.getElem?_cons_succ] at h
      exact ih n h

theorem solution : Statement := by
  refine ⟨inv_reach, ?_⟩
  intro s s' _ hm off v _ hv
  obtain ⟨t, ht⟩ := multi_prefix _ _ hm
  rw [ht]
  exact getElem?_append_some _ _ _ _ hv

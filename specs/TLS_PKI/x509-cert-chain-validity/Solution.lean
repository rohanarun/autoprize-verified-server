-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #138)

import Spec
open Autoprize

theorem verifyChain_nil_false (now r : Nat) :
    verifyChain now r [] = false := by
  simp [verifyChain]

theorem verifyChain_sound_aux (now r : Nat) :
    ∀ (chain : List Cert), verifyChain now r chain = true →
    (∀ c ∈ chain, c.notBefore ≤ now ∧ now ≤ c.notAfter) ∧
    (∀ c ∈ chain.tail, c.isCA = true) := by
  intro chain
  induction chain with
  | nil =>
    intro h
    simp [verifyChain] at h
  | cons c rest ih =>
    intro h
    cases rest with
    | nil =>
      simp only [verifyChain, timeValid, Bool.and_eq_true, decide_eq_true_eq] at h
      constructor
      · intro x hx
        rw [List.mem_singleton] at hx
        subst hx
        exact h.1
      · intro x hx
        simp at hx
    | cons parent rest' =>
      simp only [verifyChain, timeValid, Bool.and_eq_true, decide_eq_true_eq] at h
      obtain ⟨⟨⟨ht, _⟩, hca⟩, hrest⟩ := h
      have hrest' : verifyChain now r (parent :: rest') = true := hrest
      obtain ⟨ih1, ih2⟩ := ih hrest'
      constructor
      · intro x hx
        rw [List.mem_cons] at hx
        rcases hx with hx | hx
        · subst hx
          exact ht
        · exact ih1 x hx
      · intro x hx
        rw [List.tail_cons, List.mem_cons] at hx
        rcases hx with hx | hx
        · subst hx
          exact hca
        · exact ih2 x hx

theorem solution : Statement := by
  intro now rootSubj chain h
  exact verifyChain_sound_aux now rootSubj chain h

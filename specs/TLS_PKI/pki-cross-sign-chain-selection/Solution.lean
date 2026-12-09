-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #725)

import Spec
open Autoprize

theorem find_some_iff (p : CandidateChain → Bool) (cs : List CandidateChain) :
    (∃ ch, cs.find? p = some ch) ↔ (∃ ch, ch ∈ cs ∧ p ch = true) := by
  induction cs with
  | nil => simp
  | cons a l ih =>
    by_cases h : p a = true
    · have e : (a :: l).find? p = some a := by
        first
          | simp [List.find?_cons, h]
          | simp [List.find?, h]
      constructor
      · intro _
        exact ⟨a, by simp, h⟩
      · intro _
        exact ⟨a, e⟩
    · have h' : p a = false := by simpa using h
      have e : (a :: l).find? p = l.find? p := by
        first
          | simp [List.find?_cons, h']
          | simp [List.find?, h']
      rw [e, ih]
      constructor
      · rintro ⟨c, hc, hp⟩
        exact ⟨c, List.mem_cons_of_mem _ hc, hp⟩
      · rintro ⟨c, hc, hp⟩
        rcases List.mem_cons.mp hc with hca | hc'
        · subst hca
          exact absurd hp h
        · exact ⟨c, hc', hp⟩

theorem solution : Statement := by
  intro ts now cs
  unfold selectValidChain
  exact find_some_iff (isChainValid ts now) cs

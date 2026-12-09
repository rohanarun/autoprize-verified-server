-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1028)

import Spec

namespace Autoprize

theorem select_nil_parts (r : Nat) (used : List Nat) :
    (selectDistinctRacks r used []).length ≤ r ∧
      PairwiseDistinctRacks (selectDistinctRacks r used []) ∧
      (∀ m, m ∈ selectDistinctRacks r used [] → m.rackId ∉ used) := by
  cases r with
  | zero =>
      simp only [selectDistinctRacks, List.length_nil]
      exact ⟨Nat.le_refl 0, trivial, by intro m hm; simp only [List.not_mem_nil] at hm⟩
  | succ n =>
      simp only [selectDistinctRacks, List.length_nil]
      exact ⟨Nat.zero_le _, trivial, by intro m hm; simp only [List.not_mem_nil] at hm⟩

theorem select_spec (cands : List RingNode) :
    ∀ (r : Nat) (used : List Nat),
      (selectDistinctRacks r used cands).length ≤ r ∧
        PairwiseDistinctRacks (selectDistinctRacks r used cands) ∧
        (∀ m, m ∈ selectDistinctRacks r used cands → m.rackId ∉ used) := by
  induction cands with
  | nil =>
      intro r used
      exact select_nil_parts r used
  | cons x rest ih =>
      intro r used
      cases r with
      | zero =>
          simp only [selectDistinctRacks, List.length_nil]
          exact ⟨Nat.le_refl 0, trivial, by intro m hm; simp only [List.not_mem_nil] at hm⟩
      | succ n =>
          simp only [selectDistinctRacks]
          by_cases hc : used.contains x.rackId
          · rw [if_pos hc]
            exact ih (n + 1) used
          · rw [if_neg hc]
            obtain ⟨h1, h2, h3⟩ := ih n (x.rackId :: used)
            have hx : x.rackId ∉ used := by
              intro hm
              have htrue : used.contains x.rackId = true := List.contains_iff_mem.mpr hm
              rw [htrue] at hc
              exact absurd hc (by decide)
            have hnx : ∀ m, m ∈ selectDistinctRacks n (x.rackId :: used) rest →
                m.rackId ∉ used := by
              intro m hm
              have h3m := h3 m hm
              simp only [List.mem_cons, not_or] at h3m
              exact h3m.2
            have hne : ∀ m, m ∈ selectDistinctRacks n (x.rackId :: used) rest →
                m.rackId ≠ x.rackId := by
              intro m hm
              have h3m := h3 m hm
              simp only [List.mem_cons, not_or] at h3m
              exact h3m.1
            refine ⟨by simp only [List.length_cons]; omega, ?_, ?_⟩
            · simp only [PairwiseDistinctRacks]
              exact ⟨hne, h2⟩
            · intro m hm
              simp only [List.mem_cons] at hm
              cases hm with
              | inl he =>
                  rw [he]
                  exact hx
              | inr hmem => exact hnx m hmem

end Autoprize

theorem solution : Autoprize.Statement := by
  intro r candidates
  obtain ⟨h1, h2, _⟩ := Autoprize.select_spec candidates r []
  exact ⟨h2, h1⟩

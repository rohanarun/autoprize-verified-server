-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #742)

import Spec
open Autoprize

theorem listMinRtt_spec (l : List RttSample) (h : l ≠ []) :
    ∃ m : Nat, listMinRtt l = some m ∧
      (∀ s : RttSample, s ∈ l → m ≤ s.rtt) ∧
      (∃ s : RttSample, s ∈ l ∧ s.rtt = m) := by
  induction l with
  | nil => exact absurd rfl h
  | cons a t ih =>
    cases hl : listMinRtt t with
    | none =>
      have ht : t = [] := by
        cases t with
        | nil => rfl
        | cons b u =>
          exfalso
          obtain ⟨m, hm, _⟩ := ih (by simp)
          simp [hm] at hl
      subst ht
      refine ⟨a.rtt, ?_, ?_, ?_⟩
      · simp [listMinRtt]
      · intro s hs
        simp at hs
        subst hs
        exact Nat.le_refl _
      · exact ⟨a, by simp, rfl⟩
    | some m =>
      have ht : t ≠ [] := by
        intro e
        subst e
        simp [listMinRtt] at hl
      obtain ⟨m', hm', h1, ⟨w, hw, hw2⟩⟩ := ih ht
      refine ⟨min a.rtt m', ?_, ?_, ?_⟩
      · simp [listMinRtt, hm']
      · intro s hs
        simp only [List.mem_cons] at hs
        rcases hs with rfl | hs
        · exact Nat.min_le_left _ _
        · exact Nat.le_trans (Nat.min_le_right _ _) (h1 s hs)
      · by_cases hle : a.rtt ≤ m'
        · exact ⟨a, by simp, by omega⟩
        · exact ⟨w, by simp [hw], by omega⟩

theorem solution : Statement := by
  intro now winLen samples s0 hs0 ha0
  have hne : samples.filter (isActive now winLen) ≠ [] := by
    intro e
    have hmem : s0 ∈ samples.filter (isActive now winLen) :=
      List.mem_filter.mpr ⟨hs0, ha0⟩
    rw [e] at hmem
    simp at hmem
  obtain ⟨m, hm, h1, ⟨w, hw, hw2⟩⟩ := listMinRtt_spec _ hne
  refine ⟨m, hm, ?_, ?_⟩
  · intro s hs ha
    exact h1 s (List.mem_filter.mpr ⟨hs, ha⟩)
  · rw [List.mem_filter] at hw
    exact ⟨w, hw.1, hw.2, hw2⟩

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #325)

import Spec
open Autoprize

theorem inv_reach (s : PnState) (h : Reachable s) :
    (∀ pn, (PnSpace.initial, pn) ∈ s.sent -> pn < s.nextInit) ∧
    (∀ pn, (PnSpace.handshake, pn) ∈ s.sent -> pn < s.nextHs) ∧
    (∀ pn, (PnSpace.appData, pn) ∈ s.sent -> pn < s.nextApp) ∧
    s.sent.Nodup := by
  induction h with
  | base =>
    refine ⟨?_, ?_, ?_, ?_⟩ <;> simp
  | @step s0 s1 _ hst ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    cases hst with
    | sendInit =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro pn hm
        simp only [List.mem_cons] at hm
        rcases hm with e | hm
        · cases e
          dsimp only
          omega
        · have := h1 pn hm
          dsimp only
          omega
      · intro pn hm
        simp only [List.mem_cons] at hm
        rcases hm with e | hm
        · cases e
        · exact h2 pn hm
      · intro pn hm
        simp only [List.mem_cons] at hm
        rcases hm with e | hm
        · cases e
        · exact h3 pn hm
      · simp only [List.nodup_cons]
        exact ⟨fun hm => by have := h1 _ hm; omega, h4⟩
    | sendHs =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro pn hm
        simp only [List.mem_cons] at hm
        rcases hm with e | hm
        · cases e
        · exact h1 pn hm
      · intro pn hm
        simp only [List.mem_cons] at hm
        rcases hm with e | hm
        · cases e
          dsimp only
          omega
        · have := h2 pn hm
          dsimp only
          omega
      · intro pn hm
        simp only [List.mem_cons] at hm
        rcases hm with e | hm
        · cases e
        · exact h3 pn hm
      · simp only [List.nodup_cons]
        exact ⟨fun hm => by have := h2 _ hm; omega, h4⟩
    | sendApp =>
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro pn hm
        simp only [List.mem_cons] at hm
        rcases hm with e | hm
        · cases e
        · exact h1 pn hm
      · intro pn hm
        simp only [List.mem_cons] at hm
        rcases hm with e | hm
        · cases e
        · exact h2 pn hm
      · intro pn hm
        simp only [List.mem_cons] at hm
        rcases hm with e | hm
        · cases e
          dsimp only
          omega
        · have := h3 pn hm
          dsimp only
          omega
      · simp only [List.nodup_cons]
        exact ⟨fun hm => by have := h3 _ hm; omega, h4⟩

theorem solution : Statement := by
  intro s h
  exact inv_reach s h

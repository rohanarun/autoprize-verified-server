-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #409)

import Spec
open Autoprize

def ResetInvariant (s : ResetState) : Prop :=
  (∀ t, t ∈ s.peerTokens -> t ∉ s.selfTokens) ∧
  (∀ t, s.matchedToken = some t -> t ∈ s.peerTokens ∧ s.closedByReset = true)

theorem resetInvariant_base :
    ResetInvariant { peerTokens := [], selfTokens := [], closedByReset := false, matchedToken := none } := by
  unfold ResetInvariant
  refine ⟨?_, ?_⟩
  · intro t ht
    simp at ht
  · intro t ht
    simp at ht

theorem resetInvariant_step (s s' : ResetState) (h : ResetInvariant s) (hs : Step s s') :
    ResetInvariant s' := by
  unfold ResetInvariant at h
  obtain ⟨h1, h2⟩ := h
  cases hs with
  | addPeerToken tok hc hn =>
    unfold ResetInvariant
    refine ⟨?_, ?_⟩
    · intro t ht
      try dsimp only at ht ⊢
      rcases List.mem_cons.mp ht with rfl | ht'
      · exact hn
      · exact h1 t ht'
    · intro t ht
      try dsimp only at ht ⊢
      exact ⟨List.mem_cons_of_mem _ (h2 t ht).1, (h2 t ht).2⟩
  | addSelfToken tok hc hn =>
    unfold ResetInvariant
    refine ⟨?_, ?_⟩
    · intro t ht hm
      try dsimp only at ht hm
      rcases List.mem_cons.mp hm with rfl | hm'
      · exact hn ht
      · exact h1 t ht hm'
    · intro t ht
      try dsimp only at ht ⊢
      exact h2 t ht
  | recvReset tok hc hm =>
    unfold ResetInvariant
    refine ⟨?_, ?_⟩
    · intro t ht
      try dsimp only at ht ⊢
      exact h1 t ht
    · intro t ht
      try dsimp only at ht ⊢
      have e : tok = t := Option.some.inj ht
      subst e
      exact ⟨hm, rfl⟩

theorem resetInvariant_reachable (s : ResetState) (h : Reachable s) : ResetInvariant s := by
  induction h with
  | base => exact resetInvariant_base
  | step _ hs ih => exact resetInvariant_step _ _ ih hs

theorem solution : Statement := by
  intro s hs
  have hinv := resetInvariant_reachable s hs
  unfold ResetInvariant at hinv
  obtain ⟨h1, h2⟩ := hinv
  refine ⟨h1, ?_⟩
  intro t ht
  obtain ⟨hp, hc⟩ := h2 t ht
  exact ⟨hp, h1 t hp, hc⟩

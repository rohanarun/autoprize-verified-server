-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #266)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro connListed hs kv
  have hc : connListed.contains kv.1 = true ↔ kv.1 ∈ connListed := by simp
  constructor
  · intro h
    simp only [stripHopByHop, List.mem_filter] at h
    obtain ⟨hm, hp⟩ := h
    cases hs1 : stdHopByHop kv.1 <;> cases hc1 : connListed.contains kv.1 <;> simp_all
  · intro hm hs1 hn
    simp only [stripHopByHop, List.mem_filter]
    refine ⟨hm, ?_⟩
    cases hc1 : connListed.contains kv.1 <;> simp_all

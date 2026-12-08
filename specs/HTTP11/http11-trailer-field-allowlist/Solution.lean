-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #257)

import Spec
open Autoprize

theorem merge_forbidden_from_base (base trailers : List (Nat × Nat)) (kv : Nat × Nat)
    (h : kv ∈ mergeTrailers base trailers) (hf : isForbiddenTrailer kv.1 = true) :
    kv ∈ base := by
  simp only [mergeTrailers, List.mem_append, List.mem_filter] at h
  rcases h with h | ⟨_, h2⟩
  · exact h
  · simp [hf] at h2

theorem merge_keeps_base (base trailers : List (Nat × Nat)) (kv : Nat × Nat)
    (h : kv ∈ base) : kv ∈ mergeTrailers base trailers := by
  simp only [mergeTrailers, List.mem_append]
  exact Or.inl h

theorem merge_keeps_allowed (base trailers : List (Nat × Nat)) (kv : Nat × Nat)
    (h : kv ∈ trailers) (hf : isForbiddenTrailer kv.1 = false) :
    kv ∈ mergeTrailers base trailers := by
  simp only [mergeTrailers, List.mem_append, List.mem_filter]
  exact Or.inr ⟨h, by simp [hf]⟩

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro base trailers kv h hf
    exact merge_forbidden_from_base base trailers kv h hf
  · intro base trailers kv h
    exact merge_keeps_base base trailers kv h
  · intro base trailers kv h hf
    exact merge_keeps_allowed base trailers kv h hf

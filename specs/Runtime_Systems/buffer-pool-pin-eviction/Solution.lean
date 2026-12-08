-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #134)

import Spec
open Autoprize

theorem evicted_mem_cons (g f : Frame) (l : List Frame) (h : g ∈ f :: l) :
    g = f ∨ g ∈ l := List.mem_cons.mp h

theorem step_preserves (s s' : State) (hst : Step s s')
    (ih : ∀ f ∈ s.evicted, f.pinCount = 0 ∧ f.dirty = false) :
    ∀ f ∈ s'.evicted, f.pinCount = 0 ∧ f.dirty = false := by
  cases hst with
  | evictFrame slot f hCur hU hC =>
    intro g hg
    have hg' : g ∈ f :: s.evicted := hg
    rcases evicted_mem_cons g f s.evicted hg' with h | h
    · rw [h]
      exact ⟨hU, hC⟩
    · exact ih g h
  | loadPage => exact ih
  | pinPage => exact ih
  | unpinPage => exact ih
  | markDirty => exact ih
  | flushFrame => exact ih

theorem solution : Statement := by
  intro s hs
  induction hs with
  | init =>
    intro f hf
    have hf' : f ∈ ([] : List Frame) := hf
    simp at hf'
  | step _ hst ih => exact step_preserves _ _ hst ih

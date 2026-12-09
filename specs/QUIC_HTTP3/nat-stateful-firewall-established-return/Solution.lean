-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #815)

import Spec
open Autoprize

theorem part1 : ∀ src dst : Ep, ¬ allowInbound src dst [] := by
  intro src dst h
  simp [allowInbound] at h

theorem part2 : ∀ (f : TrackedFlow) (tbl : List TrackedFlow),
    allowInbound f.remoteEp f.localEp (recordOutbound f tbl) := by
  intro f tbl
  cases f with
  | mk l r =>
    unfold allowInbound recordOutbound
    exact List.Mem.head tbl

theorem part3 : ∀ (f : TrackedFlow) (src dst : Ep) (tbl : List TrackedFlow),
    (dst ≠ f.localEp ∨ src ≠ f.remoteEp) →
    (allowInbound src dst (recordOutbound f tbl) ↔ allowInbound src dst tbl) := by
  intro f src dst tbl h
  cases f with
  | mk l r =>
    unfold allowInbound recordOutbound
    rw [List.mem_cons, TrackedFlow.mk.injEq]
    constructor
    · intro h0
      cases h0 with
      | inl h12 =>
        cases h with
        | inl h => exact absurd h12.1 h
        | inr h => exact absurd h12.2 h
      | inr h3 => exact h3
    · intro h3
      exact Or.inr h3

theorem solution : Statement := ⟨part1, part2, part3⟩

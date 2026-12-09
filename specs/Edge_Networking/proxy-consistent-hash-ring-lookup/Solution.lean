-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #808)

import Spec
open Autoprize

theorem find_mem (key : Nat) :
    ∀ (l : List RingPoint) (p : RingPoint), findClockwise key l = some p → p ∈ l
  | [], p, h => by simp [findClockwise] at h
  | q :: qs, p, h => by
    simp only [findClockwise] at h
    by_cases hk : key ≤ q.pos
    · rw [if_pos hk] at h
      simp only [Option.some.injEq] at h
      subst h
      simp
    · rw [if_neg hk] at h
      simp [find_mem key qs p h]

theorem find_le (key : Nat) :
    ∀ (l : List RingPoint) (p : RingPoint), findClockwise key l = some p → key ≤ p.pos
  | [], p, h => by simp [findClockwise] at h
  | q :: qs, p, h => by
    simp only [findClockwise] at h
    by_cases hk : key ≤ q.pos
    · rw [if_pos hk] at h
      simp only [Option.some.injEq] at h
      subst h
      exact hk
    · rw [if_neg hk] at h
      exact find_le key qs p h

theorem find_exists (key : Nat) :
    ∀ (l : List RingPoint), (∃ q : RingPoint, q ∈ l ∧ key ≤ q.pos) →
      ∃ p : RingPoint, findClockwise key l = some p
  | [], ⟨q, hq, _⟩ => by simp at hq
  | r :: rs, ⟨q, hq, hk⟩ => by
    by_cases hr : key ≤ r.pos
    · exact ⟨r, by simp [findClockwise, hr]⟩
    · have hq' : q ∈ rs := by
        rcases List.mem_cons.mp hq with h | h
        · subst h
          exact absurd hk hr
        · exact h
      obtain ⟨p, hp⟩ := find_exists key rs ⟨q, hq', hk⟩
      exact ⟨p, by simp [findClockwise, hr, hp]⟩

theorem head_mem : ∀ (l : List RingPoint) (p : RingPoint), l.head? = some p → p ∈ l
  | [], p, h => by simp at h
  | q :: qs, p, h => by
    have hqp : q = p := by simpa using h
    subst hqp
    simp

theorem lookup_some (key : Nat) (ring : List RingPoint) (r : RingPoint)
    (h : findClockwise key ring = some r) : ringLookup key ring = some r := by
  simp [ringLookup, h]

theorem lookup_none (key : Nat) (ring : List RingPoint)
    (h : findClockwise key ring = none) : ringLookup key ring = ring.head? := by
  simp [ringLookup, h]

theorem solution : Statement := by
  intro ring key _
  refine ⟨?_, ?_, ?_⟩
  · intro p h
    cases hf : findClockwise key ring with
    | none =>
      rw [lookup_none key ring hf] at h
      exact head_mem ring p h
    | some r =>
      rw [lookup_some key ring r hf] at h
      simp only [Option.some.injEq] at h
      subst h
      exact find_mem key ring r hf
  · intro hne
    cases hf : findClockwise key ring with
    | none =>
      cases ring with
      | nil => exact absurd rfl hne
      | cons q qs =>
        exact ⟨q, by simp [ringLookup, hf]⟩
    | some r => exact ⟨r, lookup_some key ring r hf⟩
  · intro hex
    obtain ⟨r, hr⟩ := find_exists key ring hex
    exact ⟨r, lookup_some key ring r hr, find_le key ring r hr⟩

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: LegatronX (proof #10)

import Spec

open Autoprize

private theorem apply_preserves (q : Queue) (op : Op) (h : q.items.length ≤ q.cap) :
    (q.apply op).items.length ≤ (q.apply op).cap ∧ (q.apply op).cap = q.cap := by
  cases op with
  | push r =>
    dsimp [Queue.apply, Queue.push]
    by_cases hlt : q.items.length < q.cap
    · simp [hlt]
      exact hlt
    · simp [hlt]
      exact h
  | pop =>
    dsimp [Queue.apply, Queue.pop]
    cases hq : q.items with
    | nil => simp [hq]
    | cons r rest =>
      simp [hq] at h ⊢
      exact Nat.le_trans (Nat.le_succ _) h

private theorem run_preserves (ops : List Op) (q : Queue) (h : q.items.length ≤ q.cap) :
    (run q ops).items.length ≤ q.cap := by
  induction ops generalizing q with
  | nil => exact h
  | cons op ops ih =>
    have ⟨h1, h2⟩ := apply_preserves q op h
    have h3 := ih (q.apply op) h1
    rw [h2] at h3
    exact h3

theorem solution : Statement := by
  constructor
  · intro cap ops
    exact run_preserves ops ⟨[], cap⟩ (Nat.zero_le cap)
  · intro q r rest h
    simp [Queue.pop, h]

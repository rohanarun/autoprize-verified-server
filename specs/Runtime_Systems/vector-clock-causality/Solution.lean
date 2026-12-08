-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #113)

import Spec

open Autoprize

private theorem lt_tick_of_le {n : Nat} {a b : VClock n}
    (h : vcLe a b) (self : Fin n) : vcLt a (tick b self) := by
  constructor
  · intro i
    by_cases hi : i = self
    · exact Nat.le_trans (h i) (by simp [tick, hi])
    · simpa [tick, hi] using h i
  · exact ⟨self, by simpa [tick] using Nat.lt_succ_of_le (h self)⟩

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n vc self
    exact lt_tick_of_le (fun i => Nat.le_refl (vc i)) self
  · intro n l m self
    let merged : VClock n := fun i => max (l i) (m i)
    constructor
    · exact lt_tick_of_le (b := merged) (fun i => Nat.le_max_left (l i) (m i)) self
    · exact lt_tick_of_le (b := merged) (fun i => Nat.le_max_right (l i) (m i)) self
  · intro n a b c hab hbc
    obtain ⟨i, hi⟩ := hab.2
    exact ⟨fun j => Nat.le_trans (hab.1 j) (hbc.1 j),
      ⟨i, Nat.lt_of_lt_of_le hi (hbc.1 i)⟩⟩
  · intro n a haa
    obtain ⟨i, hi⟩ := haa.2
    exact Nat.lt_irrefl (a i) hi

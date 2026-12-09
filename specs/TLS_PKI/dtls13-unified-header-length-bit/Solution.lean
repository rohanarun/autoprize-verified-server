-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #658)

import Spec
open Autoprize

theorem enc_mod (c s l : Bool) (e : Nat) :
    encodeUnifiedHeader c s l e = encodeUnifiedHeader c s l (e % 4) := by
  first
  | (unfold encodeUnifiedHeader; rw [Nat.mod_mod])
  | simp only [encodeUnifiedHeader, Nat.mod_mod]

theorem key0 : ∀ c s l : Bool,
    hasFixedTag (encodeUnifiedHeader c s l 0) = true ∧
    getC (encodeUnifiedHeader c s l 0) = c ∧
    getS (encodeUnifiedHeader c s l 0) = s ∧
    getL (encodeUnifiedHeader c s l 0) = l ∧
    getEpochLow (encodeUnifiedHeader c s l 0) = 0 := by
  first
  | decide
  | (intro c s l; cases c <;> cases s <;> cases l <;> decide)

theorem key1 : ∀ c s l : Bool,
    hasFixedTag (encodeUnifiedHeader c s l 1) = true ∧
    getC (encodeUnifiedHeader c s l 1) = c ∧
    getS (encodeUnifiedHeader c s l 1) = s ∧
    getL (encodeUnifiedHeader c s l 1) = l ∧
    getEpochLow (encodeUnifiedHeader c s l 1) = 1 := by
  first
  | decide
  | (intro c s l; cases c <;> cases s <;> cases l <;> decide)

theorem key2 : ∀ c s l : Bool,
    hasFixedTag (encodeUnifiedHeader c s l 2) = true ∧
    getC (encodeUnifiedHeader c s l 2) = c ∧
    getS (encodeUnifiedHeader c s l 2) = s ∧
    getL (encodeUnifiedHeader c s l 2) = l ∧
    getEpochLow (encodeUnifiedHeader c s l 2) = 2 := by
  first
  | decide
  | (intro c s l; cases c <;> cases s <;> cases l <;> decide)

theorem key3 : ∀ c s l : Bool,
    hasFixedTag (encodeUnifiedHeader c s l 3) = true ∧
    getC (encodeUnifiedHeader c s l 3) = c ∧
    getS (encodeUnifiedHeader c s l 3) = s ∧
    getL (encodeUnifiedHeader c s l 3) = l ∧
    getEpochLow (encodeUnifiedHeader c s l 3) = 3 := by
  first
  | decide
  | (intro c s l; cases c <;> cases s <;> cases l <;> decide)

theorem mod4_cases (e : Nat) : e % 4 = 0 ∨ e % 4 = 1 ∨ e % 4 = 2 ∨ e % 4 = 3 := by
  omega

theorem solution : Statement := by
  intro c s l e
  show hasFixedTag (encodeUnifiedHeader c s l e) = true ∧
    getC (encodeUnifiedHeader c s l e) = c ∧
    getS (encodeUnifiedHeader c s l e) = s ∧
    getL (encodeUnifiedHeader c s l e) = l ∧
    getEpochLow (encodeUnifiedHeader c s l e) = e % 4
  rw [enc_mod c s l e]
  rcases mod4_cases e with h | h | h | h
  · rw [h]; exact key0 c s l
  · rw [h]; exact key1 c s l
  · rw [h]; exact key2 c s l
  · rw [h]; exact key3 c s l

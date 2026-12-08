-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #151)

import Spec
open Autoprize

theorem chain_zero (F : Nat → Nat → Nat) (x start : Nat) :
    chain F x start 0 = x := by
  simp [chain]

theorem chain_succ (F : Nat → Nat → Nat) (x start n : Nat) :
    chain F x start (n + 1) = F (start + n) (chain F x start n) := by
  simp [chain]

theorem chain_add (F : Nat → Nat → Nat) (x start a : Nat) :
    ∀ b : Nat, chain F (chain F x start a) (start + a) b = chain F x start (a + b) := by
  intro b
  induction b with
  | zero =>
    first
      | rw [chain_zero, Nat.add_zero]
      | simp [chain]
  | succ b ih =>
    first
      | rw [chain_succ, ih, ← Nat.add_assoc a b 1, chain_succ, Nat.add_assoc start a b]
      | (show F (start + a + b) (chain F (chain F x start a) (start + a) b)
              = F (start + (a + b)) (chain F x start (a + b))
         rw [ih, Nat.add_assoc])

theorem wots_recover (F : Nat → Nat → Nat) (w sk d : Nat) (hw : w ≥ 2) (hd : d < w) :
    wotsVerify F w (wotsSign F sk d) d = wotsPk F w sk := by
  have h := chain_add F sk 0 d (w - 1 - d)
  rw [Nat.zero_add] at h
  have e : d + (w - 1 - d) = w - 1 := by omega
  rw [e] at h
  unfold wotsVerify wotsSign wotsPk
  exact h

theorem solution : Statement :=
  ⟨fun F x start a b => chain_add F x start a b,
   fun F w sk d hw hd => wots_recover F w sk d hw hd⟩

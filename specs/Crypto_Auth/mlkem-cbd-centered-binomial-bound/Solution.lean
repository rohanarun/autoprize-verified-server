-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #124)

import Spec
open Autoprize

theorem bitSum_le_len : ∀ (k : Nat) (f : Nat → Bool), bitSum k f ≤ k := by
  intro k
  induction k with
  | zero => intro f; exact Nat.le_refl 0
  | succ n ih =>
    intro f
    have h := ih f
    rw [show bitSum (n + 1) f = (if f n then 1 else 0) + bitSum n f from rfl]
    split <;> omega

theorem bitSum_nonneg_int : ∀ (k : Nat) (f : Nat → Bool), (0 : Int) ≤ (bitSum k f : Int) := by
  intro k f
  exact Int.natCast_nonneg _

theorem solution : Statement := by
  intro eta bits
  have h1 := bitSum_le_len eta (fun j => bits (2 * j))
  have h2 := bitSum_le_len eta (fun j => bits (2 * j + 1))
  unfold cbdSample
  constructor <;> omega

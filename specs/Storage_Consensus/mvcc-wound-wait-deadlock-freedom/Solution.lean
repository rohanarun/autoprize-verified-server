-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #458)

import Spec
open Autoprize

theorem wwpath_lt {ts : Nat → Nat} {u v : Nat} (h : WWPath ts u v) : ts v < ts u := by
  induction h with
  | single e => exact e
  | cons e _ ih => exact Nat.lt_trans ih e

theorem solution : Statement := by
  intro ts u h
  exact Nat.lt_irrefl _ (wwpath_lt h)

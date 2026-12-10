-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1893)

import Spec
open Autoprize

theorem open_step_le (active cap : Nat) (h : active ≤ cap) :
    (if active < cap then active + 1 else active) ≤ cap := by
  split <;> omega

theorem close_step_le (active cap : Nat) (h : active ≤ cap) :
    active - 1 ≤ cap := by
  omega

theorem solution : Statement := by
  intro active cap isOpen h
  unfold PTls13ExporterEkm6Event
  split
  · exact open_step_le active cap h
  · exact close_step_le active cap h

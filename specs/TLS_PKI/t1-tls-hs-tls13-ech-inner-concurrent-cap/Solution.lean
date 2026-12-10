-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2031)

import Spec
open Autoprize

theorem event_le_cap (active cap : Nat) (isOpen : Bool) (h : active ≤ cap) :
    PTls13EchInner6Event active cap isOpen ≤ cap := by
  unfold PTls13EchInner6Event
  split <;> (try split) <;> omega

theorem solution : Statement := by
  intro active cap isOpen h
  exact event_le_cap active cap isOpen h

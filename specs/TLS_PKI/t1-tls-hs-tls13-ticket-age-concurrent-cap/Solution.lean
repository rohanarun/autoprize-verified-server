-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1954)

import Spec
open Autoprize

theorem ticketAge_close_le (active cap : Nat) (h : active ≤ cap) :
    active - 1 ≤ cap := by
  omega

theorem ticketAge_open_le (active cap : Nat) (h : active ≤ cap) :
    (if active < cap then active + 1 else active) ≤ cap := by
  by_cases hc : active < cap
  · rw [if_pos hc]
    omega
  · rw [if_neg hc]
    exact h

theorem ticketAge_event_le (active cap : Nat) (isOpen : Bool) (h : active ≤ cap) :
    PTls13TicketAge6Event active cap isOpen ≤ cap := by
  unfold PTls13TicketAge6Event
  cases isOpen
  · rw [if_neg (show ¬ (false = true) from by decide)]
    exact ticketAge_close_le active cap h
  · rw [if_pos (show (true = true) from rfl)]
    exact ticketAge_open_le active cap h

theorem solution : Statement := by
  intro active cap isOpen h
  exact ticketAge_event_le active cap isOpen h

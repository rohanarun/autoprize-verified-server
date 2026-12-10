-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2155)

import Spec
open Autoprize

theorem canSend_le (sent pkt recv : Nat) (h : PDtls13SeqnoReconstruct6CanSend sent pkt recv = true) :
    sent + pkt ≤ 3 * recv := by
  unfold PDtls13SeqnoReconstruct6CanSend at h
  exact of_decide_eq_true h

theorem pkt_le_of_sum_le (sent pkt recv : Nat) (h : sent + pkt ≤ 3 * recv) :
    pkt ≤ 3 * recv := by
  omega

theorem solution : Statement := by
  intro sent pkt recv h
  have h1 := canSend_le sent pkt recv h
  exact ⟨h1, pkt_le_of_sum_le sent pkt recv h1⟩

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #118)

import Spec
import Init
import Std

open Autoprize

theorem solution : Autoprize.Statement := by
  intro mss rwnd _ _ s reachable
  induction reachable with
  | init =>
    change mss ≥ mss ∧ 64 * mss ≥ 2 * mss ∧ 0 ≤ min mss rwnd
    exact ⟨Nat.le_refl _, by omega, Nat.zero_le _⟩
  | @step s _ _ transition ih =>
    obtain ⟨hCwnd, hThresh, hFlight⟩ := ih
    cases transition with
    | sendSeg _ hBound =>
      exact ⟨hCwnd, hThresh, hBound⟩
    | ackSlowStart acked _ _ =>
      refine ⟨Nat.le_trans hCwnd (Nat.le_add_right ..), hThresh, ?_⟩
      change s.inFlight - acked ≤ min (s.cwnd + mss) rwnd
      omega
    | ackCongAvoid acked _ _ =>
      refine ⟨Nat.le_trans hCwnd (Nat.le_add_right ..), hThresh, ?_⟩
      change s.inFlight - acked ≤ min (s.cwnd + max 1 (mss * mss / s.cwnd)) rwnd
      omega
    | tripleDupAck =>
      dsimp [onTripleDup]
      omega
    | timeout =>
      exact ⟨Nat.le_refl _, Nat.le_max_left .., Nat.zero_le _⟩

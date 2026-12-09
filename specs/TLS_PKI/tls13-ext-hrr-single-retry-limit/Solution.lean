-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #888)

import Spec
open Autoprize

def ClientInv (s : ClientState) : Prop :=
  s.hrrCount ≤ 1 ∧
  (s.phase = ClientPhase.waitSh → s.hrrCount = 0) ∧
  (s.phase = ClientPhase.waitShAfterHrr → s.hrrCount = 1)

theorem clientInv_init : ClientInv ({ phase := ClientPhase.waitSh, hrrCount := 0 } : ClientState) := by
  show (0 : Nat) ≤ 1 ∧ (ClientPhase.waitSh = ClientPhase.waitSh → (0 : Nat) = 0) ∧
    (ClientPhase.waitSh = ClientPhase.waitShAfterHrr → (0 : Nat) = 1)
  refine ⟨by omega, ?_, ?_⟩
  · intro _
    rfl
  · intro h
    cases h

theorem clientInv_step (s1 s2 : ClientState) (hs : ClientStep s1 s2) (ih : ClientInv s1) :
    ClientInv s2 := by
  obtain ⟨h1, h2, h3⟩ := ih
  cases hs with
  | recvFirstHrr hp =>
    have h0 : s1.hrrCount = 0 := h2 hp
    show s1.hrrCount + 1 ≤ 1 ∧
      (ClientPhase.waitShAfterHrr = ClientPhase.waitSh → s1.hrrCount + 1 = 0) ∧
      (ClientPhase.waitShAfterHrr = ClientPhase.waitShAfterHrr → s1.hrrCount + 1 = 1)
    refine ⟨by omega, ?_, ?_⟩
    · intro h
      cases h
    · intro _
      omega
  | recvSecondHrr hp =>
    show s1.hrrCount ≤ 1 ∧
      (ClientPhase.aborted = ClientPhase.waitSh → s1.hrrCount = 0) ∧
      (ClientPhase.aborted = ClientPhase.waitShAfterHrr → s1.hrrCount = 1)
    refine ⟨h1, ?_, ?_⟩
    · intro h
      cases h
    · intro h
      cases h
  | recvSh hp =>
    show s1.hrrCount ≤ 1 ∧
      (ClientPhase.connected = ClientPhase.waitSh → s1.hrrCount = 0) ∧
      (ClientPhase.connected = ClientPhase.waitShAfterHrr → s1.hrrCount = 1)
    refine ⟨h1, ?_, ?_⟩
    · intro h
      cases h
    · intro h
      cases h

theorem clientInv_reach (s : ClientState) (h : ClientReach s) : ClientInv s := by
  induction h with
  | init => exact clientInv_init
  | @step a b _ hs ih => exact clientInv_step a b hs ih

theorem solution : Statement := by
  intro s h
  exact clientInv_reach s h

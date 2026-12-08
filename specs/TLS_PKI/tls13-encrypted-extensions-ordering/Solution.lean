-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #388)

import Spec
open Autoprize

def FlightInv (s : FlightState) : Prop :=
  (s.phase ≠ FlightPhase.sentFin → s.appDataSent = 0) ∧
  (s.phase = FlightPhase.sentEE → s.sawEE = true) ∧
  (s.phase = FlightPhase.sentCert → s.sawEE = true ∧ s.sawCert = true) ∧
  (s.phase = FlightPhase.sentCV → s.sawEE = true ∧ s.sawCert = true ∧ s.sawCV = true) ∧
  (s.phase = FlightPhase.sentFin → s.sawEE = true ∧ s.sawCert = true ∧ s.sawCV = true)

theorem flightInv_base :
    FlightInv { phase := FlightPhase.init, sawEE := false, sawCert := false, sawCV := false, appDataSent := 0 } := by
  simp [FlightInv]

theorem flightInv_step (s s' : FlightState) (h : FlightInv s) (hs : Step s s') : FlightInv s' := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  cases hs <;> first | simp_all [FlightInv] | grind [FlightInv]

theorem flightInv_reachable (s : FlightState) (h : Reachable s) : FlightInv s := by
  induction h with
  | base => exact flightInv_base
  | step _ hs ih => exact flightInv_step _ _ ih hs

theorem solution : Statement := by
  intro s hs
  have h := flightInv_reachable s hs
  exact ⟨h.1, h.2.2.2.2⟩

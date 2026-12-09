-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #885)

import Spec
open Autoprize

theorem step_inv (s t : FlowState) (h : FlowStep s t) (hs : s.connSent ≤ s.connMaxData) :
    t.connSent ≤ t.connMaxData ∧ s.connMaxData ≤ t.connMaxData ∧ s.connSent ≤ t.connSent :=
  match h with
  | .sendData _ n hn => by
      show s.connSent + n ≤ s.connMaxData ∧ s.connMaxData ≤ s.connMaxData ∧ s.connSent ≤ s.connSent + n
      omega
  | .recvMaxData _ limit => by
      show s.connSent ≤ max s.connMaxData limit ∧ s.connMaxData ≤ max s.connMaxData limit ∧ s.connSent ≤ s.connSent
      have h1 := Nat.le_max_left s.connMaxData limit
      omega

theorem reach_inv (s t : FlowState) :
    FlowReach s t → s.connSent ≤ s.connMaxData →
    t.connSent ≤ t.connMaxData ∧ s.connMaxData ≤ t.connMaxData ∧ s.connSent ≤ t.connSent := by
  intro h
  induction h with
  | refl s =>
    intro hs
    exact ⟨hs, Nat.le_refl _, Nat.le_refl _⟩
  | step hstep _ ih =>
    intro hs
    have h1 := step_inv _ _ hstep hs
    have h2 := ih h1.1
    omega

theorem solution : Statement := by
  intro s0 s1 h0 hr
  exact reach_inv s0 s1 hr h0

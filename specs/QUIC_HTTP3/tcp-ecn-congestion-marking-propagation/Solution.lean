-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #797)

import Spec
open Autoprize

abbrev EcnInv (s : EcnState) : Prop :=
  s.minCwnd ≤ s.cwnd ∧ s.lastReducedEpoch ≤ s.curEpoch ∧ s.reducedCount ≤ s.lastReducedEpoch

theorem ecnInv_markCe (s : EcnState) (hs : EcnInv s) :
    EcnInv { s with eceFlag := true } := by
  obtain ⟨h1, h2, h3⟩ := hs
  exact ⟨h1, h2, h3⟩

theorem ecnInv_advanceEpoch (s : EcnState) (hs : EcnInv s) :
    EcnInv { s with curEpoch := s.curEpoch + 1 } := by
  obtain ⟨h1, h2, h3⟩ := hs
  refine ⟨h1, ?_, h3⟩
  show s.lastReducedEpoch ≤ s.curEpoch + 1
  omega

theorem ecnInv_reactEce (s : EcnState) (hNew : s.lastReducedEpoch < s.curEpoch) (hs : EcnInv s) :
    EcnInv { s with
        cwnd := max s.minCwnd (s.cwnd / 2)
        eceFlag := false
        lastReducedEpoch := s.curEpoch
        reducedCount := s.reducedCount + 1 } := by
  obtain ⟨h1, h2, h3⟩ := hs
  refine ⟨?_, ?_, ?_⟩
  · show s.minCwnd ≤ max s.minCwnd (s.cwnd / 2)
    exact Nat.le_max_left _ _
  · show s.curEpoch ≤ s.curEpoch
    exact Nat.le_refl _
  · show s.reducedCount + 1 ≤ s.curEpoch
    omega

theorem ecnInv_ackGrowth (s : EcnState) (hs : EcnInv s) :
    EcnInv { s with cwnd := s.cwnd + 1 } := by
  obtain ⟨h1, h2, h3⟩ := hs
  refine ⟨?_, h2, h3⟩
  show s.minCwnd ≤ s.cwnd + 1
  omega

theorem ecnInv_step (s t : EcnState) (h : EcnStep s t) (hs : EcnInv s) : EcnInv t := by
  cases h with
  | markCe => exact ecnInv_markCe _ hs
  | advanceEpoch => exact ecnInv_advanceEpoch _ hs
  | reactEce hEce hNew => exact ecnInv_reactEce _ hNew hs
  | ackGrowth => exact ecnInv_ackGrowth _ hs

theorem ecnInv_reach (s t : EcnState) (h : EcnReach s t) : EcnInv s → EcnInv t := by
  induction h with
  | refl => intro hs; exact hs
  | step hstep _ ih => intro hs; exact ih (ecnInv_step _ _ hstep hs)

theorem solution : Statement := by
  intro minCwnd initCwnd s hle hr
  exact ecnInv_reach _ _ hr ⟨hle, Nat.zero_le _, Nat.le_refl _⟩

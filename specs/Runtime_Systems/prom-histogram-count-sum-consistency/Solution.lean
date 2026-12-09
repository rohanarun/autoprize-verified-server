-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #874)

import Spec
open Autoprize

theorem step_infCount (s : HistState) (x : Nat) :
    (stepHist s x).infCount = s.infCount + 1 := rfl

theorem step_obsSum (s : HistState) (x : Nat) :
    (stepHist s x).obsSum = s.obsSum + x := rfl

theorem step_finCount_le (s : HistState) (x : Nat) :
    (stepHist s x).finCount ≤ s.finCount + 1 := by
  show (if x ≤ s.le then s.finCount + 1 else s.finCount) ≤ s.finCount + 1
  split <;> omega

theorem fold_props : ∀ (vs : List Nat) (s : HistState),
    (vs.foldl stepHist s).infCount = s.infCount + vs.length ∧
    (vs.foldl stepHist s).obsSum = s.obsSum + sumVals vs ∧
    (vs.foldl stepHist s).finCount ≤ s.finCount + vs.length := by
  intro vs
  induction vs with
  | nil =>
    intro s
    simp [sumVals]
  | cons x xs ih =>
    intro s
    obtain ⟨h1, h2, h3⟩ := ih (stepHist s x)
    have e1 := step_infCount s x
    have e2 := step_obsSum s x
    have e3 := step_finCount_le s x
    simp only [List.foldl_cons, List.length_cons, sumVals]
    refine ⟨?_, ?_, ?_⟩
    · omega
    · omega
    · omega

theorem solution : Statement := by
  intro le vs
  show (runHist le vs).infCount = vs.length ∧
    (runHist le vs).obsSum = sumVals vs ∧
    (runHist le vs).finCount ≤ (runHist le vs).infCount
  obtain ⟨h1, h2, h3⟩ :=
    fold_props vs { le := le, finCount := 0, infCount := 0, obsSum := 0 }
  unfold runHist
  refine ⟨?_, ?_, ?_⟩
  · simp only at h1
    omega
  · simp only at h2
    omega
  · simp only at h1 h3
    omega

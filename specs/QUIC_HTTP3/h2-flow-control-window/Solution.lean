-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1131)

import Spec
open Autoprize

theorem step_ok (st st' : FlowState) (op : FlowOp) (h1 : st.streamWin ≤ maxWin) (h2 : st.connWin ≤ maxWin)
    (h : stepFlow st op = some st') : st'.streamWin ≤ maxWin ∧ st'.connWin ≤ maxWin := by
  cases op with
  | sendData n =>
    simp only [stepFlow] at h
    split at h
    · simp only [Option.some.injEq] at h; subst h; dsimp only; omega
    · simp at h
  | updStream inc =>
    simp only [stepFlow] at h
    split at h
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      simp only [Option.some.injEq] at h; subst h; dsimp only; omega
    · simp at h
  | updConn inc =>
    simp only [stepFlow] at h
    split at h
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      simp only [Option.some.injEq] at h; subst h; dsimp only; omega
    · simp at h

theorem run_ok : ∀ (ops : List FlowOp) (st st' : FlowState), st.streamWin ≤ maxWin → st.connWin ≤ maxWin →
    runFlow st ops = some st' → st'.streamWin ≤ maxWin ∧ st'.connWin ≤ maxWin := by
  intro ops
  induction ops with
  | nil => intro st st' h1 h2 h; simp only [runFlow, Option.some.injEq] at h; subst h; exact ⟨h1, h2⟩
  | cons op ops ih =>
    intro st st' h1 h2 h
    simp only [runFlow] at h
    cases hs : stepFlow st op with
    | none => simp [hs] at h
    | some s1 =>
      simp only [hs] at h
      have ⟨a, b⟩ := step_ok st s1 op h1 h2 hs
      exact ih s1 st' a b h

theorem solution : Autoprize.Statement := by
  intro st st' ops h1 h2 h
  exact run_ok ops st st' h1 h2 h

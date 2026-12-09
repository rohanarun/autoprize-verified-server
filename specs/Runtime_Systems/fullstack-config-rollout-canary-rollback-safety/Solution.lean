-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #904)

import Spec
open Autoprize

theorem step_promote_pos (s : CanaryState) (d : Nat) (hc : s.canaryErrors < s.maxErrors) :
    stepCanary s (CanaryOp.promote d) = { s with canaryWeight := Nat.min 100 (s.canaryWeight + d) } := by
  first
  | exact if_pos hc
  | (simp only [stepCanary, if_pos hc]; done)
  | simp [stepCanary, hc]

theorem step_promote_neg (s : CanaryState) (d : Nat) (hc : ¬ s.canaryErrors < s.maxErrors) :
    stepCanary s (CanaryOp.promote d) = { s with canaryWeight := 0 } := by
  first
  | exact if_neg hc
  | (simp only [stepCanary, if_neg hc]; done)
  | simp [stepCanary, hc]

theorem step_err_pos (s : CanaryState) (hc : s.maxErrors ≤ s.canaryErrors + 1) :
    stepCanary s CanaryOp.recordError = { s with canaryErrors := s.canaryErrors + 1, canaryWeight := 0 } := by
  first
  | exact if_pos hc
  | (simp only [stepCanary, if_pos hc]; done)
  | simp [stepCanary, hc]

theorem step_err_neg (s : CanaryState) (hc : ¬ s.maxErrors ≤ s.canaryErrors + 1) :
    stepCanary s CanaryOp.recordError = { s with canaryErrors := s.canaryErrors + 1 } := by
  first
  | exact if_neg hc
  | (simp only [stepCanary, if_neg hc]; done)
  | simp [stepCanary, hc]

theorem min100_le (a : Nat) : Nat.min 100 a ≤ 100 := by
  first
  | exact Nat.min_le_left _ _
  | omega
  | (simp only [Nat.min_def]; split <;> omega)

theorem stepCanary_maxErrors (s : CanaryState) (op : CanaryOp) :
    (stepCanary s op).maxErrors = s.maxErrors := by
  cases op with
  | promote d =>
    by_cases hc : s.canaryErrors < s.maxErrors
    · rw [step_promote_pos s d hc]
    · rw [step_promote_neg s d hc]
  | recordError =>
    by_cases hc : s.maxErrors ≤ s.canaryErrors + 1
    · rw [step_err_pos s hc]
    · rw [step_err_neg s hc]

theorem stepCanary_inv (s : CanaryState) (op : CanaryOp)
    (h1 : s.canaryWeight ≤ 100)
    (h2 : s.maxErrors ≤ s.canaryErrors → s.canaryWeight = 0) :
    (stepCanary s op).canaryWeight ≤ 100 ∧
    ((stepCanary s op).maxErrors ≤ (stepCanary s op).canaryErrors →
      (stepCanary s op).canaryWeight = 0) := by
  cases op with
  | promote d =>
    by_cases hc : s.canaryErrors < s.maxErrors
    · rw [step_promote_pos s d hc]
      exact ⟨min100_le (s.canaryWeight + d),
        fun h3 => absurd (show s.maxErrors ≤ s.canaryErrors from h3) (by omega)⟩
    · rw [step_promote_neg s d hc]
      exact ⟨Nat.zero_le 100, fun _ => rfl⟩
  | recordError =>
    by_cases hc : s.maxErrors ≤ s.canaryErrors + 1
    · rw [step_err_pos s hc]
      exact ⟨Nat.zero_le 100, fun _ => rfl⟩
    · rw [step_err_neg s hc]
      exact ⟨h1, fun h3 => absurd (show s.maxErrors ≤ s.canaryErrors + 1 from h3) hc⟩

theorem foldl_maxErrors (ops : List CanaryOp) :
    ∀ s : CanaryState, (ops.foldl stepCanary s).maxErrors = s.maxErrors := by
  induction ops with
  | nil => intro s; rfl
  | cons op rest ih =>
    intro s
    exact (ih (stepCanary s op)).trans (stepCanary_maxErrors s op)

theorem foldl_inv (ops : List CanaryOp) :
    ∀ s : CanaryState, s.canaryWeight ≤ 100 →
      (s.maxErrors ≤ s.canaryErrors → s.canaryWeight = 0) →
      (ops.foldl stepCanary s).canaryWeight ≤ 100 ∧
      ((ops.foldl stepCanary s).maxErrors ≤ (ops.foldl stepCanary s).canaryErrors →
        (ops.foldl stepCanary s).canaryWeight = 0) := by
  induction ops with
  | nil => intro s h1 h2; exact ⟨h1, h2⟩
  | cons op rest ih =>
    intro s h1 h2
    have hs := stepCanary_inv s op h1 h2
    exact ih (stepCanary s op) hs.1 hs.2

theorem solution : Statement := by
  intro maxErrors ops
  show (runCanary maxErrors ops).canaryWeight ≤ 100 ∧
    (maxErrors ≤ (runCanary maxErrors ops).canaryErrors → (runCanary maxErrors ops).canaryWeight = 0)
  unfold runCanary
  have hmax := foldl_maxErrors ops { maxErrors := maxErrors, canaryWeight := 0, canaryErrors := 0 }
  have hinv := foldl_inv ops { maxErrors := maxErrors, canaryWeight := 0, canaryErrors := 0 }
    (Nat.zero_le 100) (fun _ => rfl)
  refine ⟨hinv.1, fun h => hinv.2 ?_⟩
  rw [hmax]
  exact h

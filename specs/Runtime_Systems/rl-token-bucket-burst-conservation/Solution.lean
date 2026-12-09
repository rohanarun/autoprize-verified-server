-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #862)

import Spec
open Autoprize

theorem min_le_cap (a b : Nat) : Nat.min a b ≤ a := by
  by_cases hm : a ≤ b
  · have e : Nat.min a b = a := if_pos hm
    rw [e]; exact Nat.le_refl a
  · have e : Nat.min a b = b := if_neg hm
    rw [e]; omega

theorem min_le_sum (a b : Nat) : Nat.min a b ≤ b := by
  by_cases hm : a ≤ b
  · have e : Nat.min a b = a := if_pos hm
    rw [e]; exact hm
  · have e : Nat.min a b = b := if_neg hm
    rw [e]; exact Nat.le_refl b

theorem step_inv (K : Nat) (s : BucketState) (op : BucketOp)
    (h1 : s.tokens ≤ s.cap) (h2 : s.tokens + s.consumed ≤ K + s.refilled) :
    (stepBucket s op).cap = s.cap ∧ (stepBucket s op).tokens ≤ (stepBucket s op).cap ∧
    (stepBucket s op).tokens + (stepBucket s op).consumed ≤ K + (stepBucket s op).refilled := by
  cases op with
  | refill n =>
    refine ⟨rfl, ?_, ?_⟩
    · show Nat.min s.cap (s.tokens + n) ≤ s.cap
      exact min_le_cap s.cap (s.tokens + n)
    · show Nat.min s.cap (s.tokens + n) + s.consumed ≤ K + (s.refilled + n)
      have := min_le_sum s.cap (s.tokens + n)
      omega
  | consume c =>
    by_cases hc : c ≤ s.tokens
    · have e : stepBucket s (.consume c) =
          { s with tokens := s.tokens - c, consumed := s.consumed + c } := if_pos hc
      rw [e]
      refine ⟨rfl, ?_, ?_⟩
      · show s.tokens - c ≤ s.cap
        omega
      · show s.tokens - c + (s.consumed + c) ≤ K + s.refilled
        omega
    · have e : stepBucket s (.consume c) = s := if_neg hc
      rw [e]
      exact ⟨rfl, h1, h2⟩

theorem run_nil (s : BucketState) : runBucket [] s = s := rfl

theorem run_cons (op : BucketOp) (rest : List BucketOp) (s : BucketState) :
    runBucket (op :: rest) s = runBucket rest (stepBucket s op) := rfl

theorem run_inv (K : Nat) (ops : List BucketOp) : ∀ (s : BucketState),
    s.tokens ≤ s.cap → s.tokens + s.consumed ≤ K + s.refilled →
    (runBucket ops s).cap = s.cap ∧ (runBucket ops s).tokens ≤ (runBucket ops s).cap ∧
    (runBucket ops s).tokens + (runBucket ops s).consumed ≤ K + (runBucket ops s).refilled := by
  induction ops with
  | nil =>
    intro s h1 h2
    rw [run_nil]
    exact ⟨rfl, h1, h2⟩
  | cons op rest ih =>
    intro s h1 h2
    have hs := step_inv K s op h1 h2
    have hr := ih (stepBucket s op) hs.2.1 hs.2.2
    rw [run_cons]
    exact ⟨hr.1.trans hs.1, hr.2.1, hr.2.2⟩

theorem solution : Statement := by
  intro cap init ops h
  have hinv := run_inv init ops
    { cap := cap, tokens := init, refilled := 0, consumed := 0 } h (Nat.le_refl _)
  have hcap : (runBucket ops { cap := cap, tokens := init, refilled := 0, consumed := 0 }).cap = cap :=
    hinv.1
  have htok : (runBucket ops { cap := cap, tokens := init, refilled := 0, consumed := 0 }).tokens ≤ cap := by
    have := hinv.2.1
    rw [hcap] at this
    exact this
  exact ⟨htok, hinv.2.2⟩

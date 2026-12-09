-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #528)

import Spec
open Autoprize

/-! Proof for autoprize challenge `http-accept-qvalue-negotiation`.
  `none_all_zero`: a `none` result means every offer has q = 0.
  `some_best`:     a `some m` result is an offer with q > 0 and maximal q.
  Then `none ↔ all zero` follows from the two. -/

theorem none_all_zero : ∀ (offers : List MediaOffer),
    selectBestMedia offers = none → ∀ m ∈ offers, m.qval = 0 := by
  intro offers
  induction offers with
  | nil => intro _ m hm; cases hm
  | cons x rest ih =>
    intro h m hm
    unfold selectBestMedia at h
    cases hr : selectBestMedia rest with
    | none =>
      simp only [hr] at h
      by_cases hx : x.qval > 0
      · simp [hx] at h
      · cases hm with
        | head => omega
        | tail _ hm' => exact ih hr m hm'
    | some best =>
      simp only [hr] at h
      split at h <;> simp at h

theorem some_best : ∀ (offers : List MediaOffer) (m : MediaOffer),
    selectBestMedia offers = some m →
      m ∈ offers ∧ m.qval > 0 ∧ ∀ m' ∈ offers, m'.qval ≤ m.qval := by
  intro offers
  induction offers with
  | nil => intro m h; simp [selectBestMedia] at h
  | cons x rest ih =>
    intro m h
    unfold selectBestMedia at h
    cases hr : selectBestMedia rest with
    | none =>
      simp only [hr] at h
      have hz := none_all_zero rest hr
      by_cases hx : x.qval > 0
      · simp [hx] at h
        subst h
        refine ⟨List.Mem.head _, hx, ?_⟩
        intro m' hm'
        cases hm' with
        | head => exact Nat.le_refl _
        | tail _ hm'' => have := hz m' hm''; omega
      · simp [hx] at h
    | some best =>
      simp only [hr] at h
      obtain ⟨hbm, hbq, hbmax⟩ := ih best hr
      split at h
      · rename_i hc
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
        cases h
        refine ⟨List.Mem.head _, hc.1, ?_⟩
        intro m' hm'
        cases hm' with
        | head => exact Nat.le_refl _
        | tail _ hm'' => have := hbmax m' hm''; omega
      · cases h
        refine ⟨List.Mem.tail _ hbm, hbq, ?_⟩
        intro m' hm'
        rename_i hc
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
        cases hm' with
        | head => omega
        | tail _ hm'' => exact hbmax m' hm''

theorem solution : Statement := by
  refine ⟨some_best, ?_⟩
  intro offers
  constructor
  · exact none_all_zero offers
  · intro hz
    cases h : selectBestMedia offers with
    | none => rfl
    | some m =>
      obtain ⟨hm, hq, _⟩ := some_best offers m h
      have := hz m hm
      omega

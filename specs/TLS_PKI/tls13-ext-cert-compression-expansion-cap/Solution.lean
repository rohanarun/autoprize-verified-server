-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #568)

import Spec
open Autoprize

theorem accept_guard (offered : List Nat) (maxSize : Nat)
    (decomp : Nat → List UInt8 → Option (List UInt8))
    (cc : CompressedCert) (raw : List UInt8)
    (h : acceptCompressedCert offered maxSize decomp cc = some raw) :
    cc.algId ∈ offered ∧ cc.declaredLen ≤ maxSize := by
  unfold acceptCompressedCert at h
  by_cases hc : (offered.contains cc.algId && decide (cc.declaredLen ≤ maxSize)) = true
  · simp only [Bool.and_eq_true, List.contains_iff_mem, decide_eq_true_eq] at hc
    exact hc
  · rw [if_neg hc] at h
    simp at h

theorem accept_len (offered : List Nat) (maxSize : Nat)
    (decomp : Nat → List UInt8 → Option (List UInt8))
    (cc : CompressedCert) (raw : List UInt8)
    (h : acceptCompressedCert offered maxSize decomp cc = some raw) :
    raw.length = cc.declaredLen := by
  unfold acceptCompressedCert at h
  by_cases hc : (offered.contains cc.algId && decide (cc.declaredLen ≤ maxSize)) = true
  · rw [if_pos hc] at h
    cases hd : decomp cc.algId cc.payload with
    | none =>
      rw [hd] at h
      simp at h
    | some r =>
      rw [hd] at h
      dsimp only at h
      by_cases hl : (r.length == cc.declaredLen) = true
      · rw [if_pos hl] at h
        cases h
        simpa using hl
      · rw [if_neg hl] at h
        simp at h
  · rw [if_neg hc] at h
    simp at h

theorem solution : Statement := by
  intro offered maxSize decomp cc raw h
  have g := accept_guard offered maxSize decomp cc raw h
  have l := accept_len offered maxSize decomp cc raw h
  refine ⟨g.1, ?_, l⟩
  omega

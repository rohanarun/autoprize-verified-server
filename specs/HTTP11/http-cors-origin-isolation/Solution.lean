-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #119)

import Spec
open Autoprize

theorem evalCors_none (allowlist : List Nat) (allowCreds withCreds : Bool) :
    evalCors allowlist allowCreds none withCreds =
      { allowed := true, acao := .none, credentials := false, varyOrigin := false } := rfl

theorem evalCors_mem (allowlist : List Nat) (allowCreds withCreds : Bool) (orig : Nat)
    (h : orig ∈ allowlist) :
    evalCors allowlist allowCreds (some orig) withCreds =
      { allowed := true, acao := .exact orig, credentials := allowCreds, varyOrigin := true } := by
  simp [evalCors, h]

theorem evalCors_wild (allowlist : List Nat) (allowCreds withCreds : Bool) (orig : Nat)
    (h : orig ∉ allowlist) (h2 : (!allowCreds && !withCreds && allowlist.isEmpty) = true) :
    evalCors allowlist allowCreds (some orig) withCreds =
      { allowed := true, acao := .wildcard, credentials := false, varyOrigin := false } := by
  first
  | simp only [evalCors, if_neg h, if_pos h2]
  | simp [evalCors, h, h2]

theorem evalCors_deny (allowlist : List Nat) (allowCreds withCreds : Bool) (orig : Nat)
    (h : orig ∉ allowlist) (h2 : ¬ (!allowCreds && !withCreds && allowlist.isEmpty) = true) :
    evalCors allowlist allowCreds (some orig) withCreds =
      { allowed := false, acao := .none, credentials := false, varyOrigin := true } := by
  first
  | simp only [evalCors, if_neg h, if_neg h2]
  | simp [evalCors, h, h2]

theorem solution : Statement := by
  intro allowlist allowCreds reqOrigin withCreds
  cases reqOrigin with
  | none =>
    dsimp only
    rw [evalCors_none]
    refine ⟨?_, ?_, ?_⟩
    · intro hc
      simp at hc
    · intro o ho
      simp at ho
    · intro o ho
      simp at ho
  | some orig =>
    dsimp only
    by_cases h : orig ∈ allowlist
    · rw [evalCors_mem allowlist allowCreds withCreds orig h]
      refine ⟨?_, ?_, ?_⟩
      · intro hc
        simp at hc
      · intro o ho
        simp at ho
        subst ho
        exact ⟨h, rfl⟩
      · intro o ho _ _
        simp at ho
        subst ho
        exact h
    · by_cases h2 : (!allowCreds && !withCreds && allowlist.isEmpty) = true
      · rw [evalCors_wild allowlist allowCreds withCreds orig h h2]
        refine ⟨?_, ?_, ?_⟩
        · intro hc
          simp at hc
        · intro o ho
          simp at ho
        · intro o _ hw _
          subst hw
          cases allowCreds <;> simp at h2
      · rw [evalCors_deny allowlist allowCreds withCreds orig h h2]
        refine ⟨?_, ?_, ?_⟩
        · intro hc
          simp at hc
        · intro o ho
          simp at ho
        · intro o _ _ ha
          simp at ha

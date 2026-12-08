-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #304)

import Spec
open Autoprize

theorem buildCors_hit (l : List Nat) (x : Nat) (c : Bool) (h : x ∈ l) :
    buildCors l x c = { acao := .exact x, allowCreds := c } := by
  simp [buildCors, h]

theorem buildCors_miss_nocreds (l : List Nat) (x : Nat) (h : x ∉ l) :
    buildCors l x false = { acao := .wildcard, allowCreds := false } := by
  simp [buildCors, h]

theorem buildCors_miss_creds (l : List Nat) (x : Nat) (h : x ∉ l) :
    buildCors l x true = { acao := .none, allowCreds := false } := by
  simp [buildCors, h]

theorem solution : Statement := by
  intro allowlist orig creds
  by_cases h : orig ∈ allowlist
  · rw [buildCors_hit allowlist orig creds h]
    refine ⟨?_, ?_⟩
    · intro _
      refine ⟨?_, rfl, h⟩
      intro hc
      cases hc
    · intro hc
      cases hc
  · cases creds with
    | false =>
      rw [buildCors_miss_nocreds allowlist orig h]
      refine ⟨?_, ?_⟩
      · intro hc
        cases hc
      · intro _
        rfl
    | true =>
      rw [buildCors_miss_creds allowlist orig h]
      refine ⟨?_, ?_⟩
      · intro hc
        cases hc
      · intro hc
        cases hc

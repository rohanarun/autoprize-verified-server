-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #851)
-- Auto-wired verbatim from specs/Edge_Networking/proxy-http-smuggling-cl-te-rejection/Solution.lean (sha256:9e0c4e3fa469ac3d)

import CommunityProofs.HttpSmuggling.Spec

namespace Community.HttpSmuggling

open Autoprize

theorem autoprize_allEqual_mem (v : Nat) : ∀ (vs : List Nat), allEqual v vs = true → ∀ x, x ∈ vs → x = v := by
  intro vs
  induction vs with
  | nil => intro _ x hx; simp at hx
  | cons y ys ih =>
    intro h x hx
    simp [allEqual] at h
    rcases List.mem_cons.mp hx with hx | hx
    · rw [hx]; exact h.1
    · exact ih h.2 x hx

theorem autoprize_part1 (v : Nat) (vs : List Nat) : parseFraming true (v :: vs) = none := by
  simp [parseFraming]

theorem autoprize_allEqual_cons_false (v1 v2 : Nat) (rest : List Nat) (h : v1 ≠ v2) :
    allEqual v1 (v2 :: rest) = false := by
  have h' : (v2 == v1) = false := by
    cases hb : (v2 == v1) with
    | false => rfl
    | true => exact absurd (beq_iff_eq.mp hb).symm h
  simp only [allEqual, h', Bool.false_and]

theorem autoprize_part2 (v1 v2 : Nat) (rest : List Nat) (h : v1 ≠ v2) :
    parseFraming false (v1 :: v2 :: rest) = none := by
  have h' := autoprize_allEqual_cons_false v1 v2 rest h
  simp [parseFraming, h']

theorem autoprize_part3 (hasTe : Bool) (clVals : List Nat) (n : Nat)
    (h : parseFraming hasTe clVals = some (.fixedLen n)) :
    hasTe = false ∧ ∀ x : Nat, x ∈ clVals → x = n := by
  cases hasTe with
  | true =>
    cases clVals with
    | nil => simp [parseFraming] at h
    | cons v vs => simp [parseFraming] at h
  | false =>
    cases clVals with
    | nil => simp [parseFraming] at h
    | cons v vs =>
      refine ⟨rfl, ?_⟩
      by_cases hv : allEqual v vs = true
      · have hn : v = n := by
          simp [parseFraming, hv] at h
          omega
        intro x hx
        rcases List.mem_cons.mp hx with hx | hx
        · rw [hx, hn]
        · rw [← hn]; exact autoprize_allEqual_mem v vs hv x hx
      · simp [parseFraming, hv] at h

theorem solution : Statement :=
  ⟨autoprize_part1, autoprize_part2, autoprize_part3⟩

end Community.HttpSmuggling

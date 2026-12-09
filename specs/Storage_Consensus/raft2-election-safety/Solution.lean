-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1105)

import Spec
open Autoprize

theorem disj (voteOf : Nat → Option Nat) (c1 c2 : Nat) (h : c1 ≠ c2) : ∀ l : List Nat,
    l.countP (fun i => voteOf i == some c1) + l.countP (fun i => voteOf i == some c2) ≤ l.length := by
  intro l
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.countP_cons, List.length_cons]
    rcases hv : voteOf a with _ | v
    · simp [hv] <;> omega
    · by_cases e1 : v = c1
      · subst e1
        simp [hv, h] <;> omega
      · by_cases e2 : v = c2
        · subst e2
          simp [hv, e1] <;> omega
        · simp [hv, e1, e2] <;> omega

theorem solution : Autoprize.Statement := by
  intro n c1 c2 voteOf h1 h2
  by_cases hc : c1 = c2
  · exact hc
  · exfalso
    have := disj voteOf c1 c2 hc (List.range n)
    simp only [List.length_range] at this
    unfold countVotes at h1 h2
    omega

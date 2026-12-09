-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #689)

import Spec
open Autoprize

theorem qpackMono (k1 k2 : Nat) (h : k1 ≤ k2) :
    ∀ rics : List Nat, blockedCount k2 rics ≤ blockedCount k1 rics
  | [] => by simp [blockedCount]
  | r :: rs => by
    have ih := qpackMono k1 k2 h rs
    unfold blockedCount at *
    simp only [List.filter_cons]
    by_cases h1 : k1 < r <;> by_cases h2 : k2 < r <;> simp [h1, h2] <;> omega

theorem qpackZero (k : Nat) :
    ∀ rics : List Nat, (∀ r, r ∈ rics → r ≤ k) → blockedCount k rics = 0
  | [] => by intro _; simp [blockedCount]
  | r :: rs => by
    intro hall
    have ih := qpackZero k rs (fun x hx => hall x (List.mem_cons_of_mem _ hx))
    have hr : r ≤ k := hall r (List.mem_cons_self ..)
    have hn : ¬ k < r := by omega
    unfold blockedCount at *
    simp only [List.filter_cons, hn, decide_false]
    simpa using ih

theorem solution : Statement :=
  ⟨fun k1 k2 rics h => qpackMono k1 k2 h rics, fun k rics h => qpackZero k rics h⟩

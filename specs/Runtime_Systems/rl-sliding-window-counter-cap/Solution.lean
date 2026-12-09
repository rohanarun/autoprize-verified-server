-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1189)

import Spec
open Autoprize

theorem step_le (win limit : Nat) (log : List Nat) (now : Nat) (h : log.length ≤ limit) :
    (stepWindow win limit log now).length ≤ limit := by
  unfold stepWindow
  have hp : (pruneLog win now log).length ≤ log.length := List.length_filter_le _ _
  dsimp only
  split
  · simp only [List.length_cons]; omega
  · omega

theorem fold_le (win limit : Nat) : ∀ (arr : List Nat) (log : List Nat), log.length ≤ limit →
    (arr.foldl (stepWindow win limit) log).length ≤ limit := by
  intro arr
  induction arr with
  | nil => intro log h; exact h
  | cons a as ih =>
    intro log h
    simp only [List.foldl_cons]
    exact ih _ (step_le win limit log a h)

theorem solution : Autoprize.Statement := by
  intro win limit arrivals
  refine ⟨fold_le win limit arrivals [] (by simp), fun log now => ⟨?_, step_le win limit log now⟩⟩
  intro ts hts
  unfold pruneLog at hts
  simp only [List.mem_filter, decide_eq_true_eq] at hts
  exact hts.2

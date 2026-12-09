-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #759)

import Spec
open Autoprize

theorem dlpb_step_le (b : Nat) (h : HopBudget) : stepDeadline b h ≤ b := by
  unfold stepDeadline
  exact Nat.le_trans (Nat.min_le_left (b - h.elapsed) h.hopCap) (Nat.sub_le b h.elapsed)

theorem dlpb_step_cap (b : Nat) (h : HopBudget) : stepDeadline b h ≤ h.hopCap := by
  unfold stepDeadline
  exact Nat.min_le_right _ _

theorem dlpb_fold_le : ∀ (hops : List HopBudget) (b : Nat), hops.foldl stepDeadline b ≤ b := by
  intro hops
  induction hops with
  | nil => intro b; simp
  | cons x xs ih =>
    intro b
    simp only [List.foldl_cons]
    exact Nat.le_trans (ih _) (dlpb_step_le b x)

theorem dlpb_fold_cap : ∀ (hops : List HopBudget) (b : Nat) (h : HopBudget),
    h ∈ hops → hops.foldl stepDeadline b ≤ h.hopCap := by
  intro hops
  induction hops with
  | nil => intro b h hm; simp at hm
  | cons x xs ih =>
    intro b h hm
    simp only [List.foldl_cons]
    cases hm with
    | head => exact Nat.le_trans (dlpb_fold_le xs _) (dlpb_step_cap b x)
    | tail _ hm' => exact ih _ h hm'

theorem solution : Statement := by
  intro initBudget hops
  exact ⟨dlpb_fold_le hops initBudget, fun h hm => dlpb_fold_cap hops initBudget h hm⟩

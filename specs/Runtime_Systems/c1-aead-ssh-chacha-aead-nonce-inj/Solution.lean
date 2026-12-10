-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1630)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  first
  | (omega; done)
  | ((intros; omega); done)
  | ((intros; constructor <;> intros <;> omega); done)
  | ((intros; subst_vars; omega); done)
  | ((intros; rfl); done)
  | (trivial; done)
  | ((intros; simp_all [PSshChachaAead0Nonce]; done); done)
  | ((intros; simp_all [PSshChachaAead0Nonce] <;> omega); done)
  | ((intros; simp [PSshChachaAead0Nonce, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PSshChachaAead0Nonce] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PSshChachaAead0Nonce] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PSshChachaAead0Nonce] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PSshChachaAead0Nonce at *; omega); done)
  | ((intros; unfold PSshChachaAead0Nonce at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PSshChachaAead0Nonce]); done)
  | ((intro a; induction a <;> simp_all [PSshChachaAead0Nonce] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PSshChachaAead0Nonce] | cons x xs ih => simp_all [PSshChachaAead0Nonce] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PSshChachaAead0Nonce] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PSshChachaAead0Nonce] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PSshChachaAead0Nonce] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1382)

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
  | ((intros; simp_all [PAegis128l8InRange]; done); done)
  | ((intros; simp_all [PAegis128l8InRange] <;> omega); done)
  | ((intros; simp [PAegis128l8InRange, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PAegis128l8InRange] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PAegis128l8InRange] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PAegis128l8InRange] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PAegis128l8InRange at *; omega); done)
  | ((intros; unfold PAegis128l8InRange at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PAegis128l8InRange]); done)
  | ((intro a; induction a <;> simp_all [PAegis128l8InRange] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PAegis128l8InRange] | cons x xs ih => simp_all [PAegis128l8InRange] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PAegis128l8InRange] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PAegis128l8InRange] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PAegis128l8InRange] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

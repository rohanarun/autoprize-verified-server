-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1384)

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
  | ((intros; simp_all [PAegis2568InRange]; done); done)
  | ((intros; simp_all [PAegis2568InRange] <;> omega); done)
  | ((intros; simp [PAegis2568InRange, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PAegis2568InRange] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PAegis2568InRange] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PAegis2568InRange] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PAegis2568InRange at *; omega); done)
  | ((intros; unfold PAegis2568InRange at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PAegis2568InRange]); done)
  | ((intro a; induction a <;> simp_all [PAegis2568InRange] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PAegis2568InRange] | cons x xs ih => simp_all [PAegis2568InRange] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PAegis2568InRange] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PAegis2568InRange] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PAegis2568InRange] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

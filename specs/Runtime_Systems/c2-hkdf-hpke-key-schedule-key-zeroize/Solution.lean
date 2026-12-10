-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1714)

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
  | ((intros; simp_all [PHpkeKeySchedule4Step]; done); done)
  | ((intros; simp_all [PHpkeKeySchedule4Step] <;> omega); done)
  | ((intros; simp [PHpkeKeySchedule4Step, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PHpkeKeySchedule4Step] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PHpkeKeySchedule4Step] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PHpkeKeySchedule4Step] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PHpkeKeySchedule4Step at *; omega); done)
  | ((intros; unfold PHpkeKeySchedule4Step at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PHpkeKeySchedule4Step]); done)
  | ((intro a; induction a <;> simp_all [PHpkeKeySchedule4Step] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PHpkeKeySchedule4Step] | cons x xs ih => simp_all [PHpkeKeySchedule4Step] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PHpkeKeySchedule4Step] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PHpkeKeySchedule4Step] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PHpkeKeySchedule4Step] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1697)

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
  | ((intros; simp_all [PHpkeKeySchedule7PrefixLen]; done); done)
  | ((intros; simp_all [PHpkeKeySchedule7PrefixLen] <;> omega); done)
  | ((intros; simp [PHpkeKeySchedule7PrefixLen, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PHpkeKeySchedule7PrefixLen] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PHpkeKeySchedule7PrefixLen] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PHpkeKeySchedule7PrefixLen] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PHpkeKeySchedule7PrefixLen at *; omega); done)
  | ((intros; unfold PHpkeKeySchedule7PrefixLen at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PHpkeKeySchedule7PrefixLen]); done)
  | ((intro a; induction a <;> simp_all [PHpkeKeySchedule7PrefixLen] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PHpkeKeySchedule7PrefixLen] | cons x xs ih => simp_all [PHpkeKeySchedule7PrefixLen] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PHpkeKeySchedule7PrefixLen] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PHpkeKeySchedule7PrefixLen] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PHpkeKeySchedule7PrefixLen] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

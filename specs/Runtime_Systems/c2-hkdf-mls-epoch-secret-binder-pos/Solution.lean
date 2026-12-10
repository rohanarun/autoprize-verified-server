-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1739)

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
  | ((intros; simp_all [PMlsEpochSecret7PrefixLen]; done); done)
  | ((intros; simp_all [PMlsEpochSecret7PrefixLen] <;> omega); done)
  | ((intros; simp [PMlsEpochSecret7PrefixLen, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PMlsEpochSecret7PrefixLen] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PMlsEpochSecret7PrefixLen] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PMlsEpochSecret7PrefixLen] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PMlsEpochSecret7PrefixLen at *; omega); done)
  | ((intros; unfold PMlsEpochSecret7PrefixLen at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PMlsEpochSecret7PrefixLen]); done)
  | ((intro a; induction a <;> simp_all [PMlsEpochSecret7PrefixLen] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PMlsEpochSecret7PrefixLen] | cons x xs ih => simp_all [PMlsEpochSecret7PrefixLen] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PMlsEpochSecret7PrefixLen] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PMlsEpochSecret7PrefixLen] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PMlsEpochSecret7PrefixLen] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1740)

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
  | ((intros; simp_all [PMlsEpochSecret0LabelTag]; done); done)
  | ((intros; simp_all [PMlsEpochSecret0LabelTag] <;> omega); done)
  | ((intros; simp [PMlsEpochSecret0LabelTag, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PMlsEpochSecret0LabelTag] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PMlsEpochSecret0LabelTag] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PMlsEpochSecret0LabelTag] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PMlsEpochSecret0LabelTag at *; omega); done)
  | ((intros; unfold PMlsEpochSecret0LabelTag at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PMlsEpochSecret0LabelTag]); done)
  | ((intro a; induction a <;> simp_all [PMlsEpochSecret0LabelTag] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PMlsEpochSecret0LabelTag] | cons x xs ih => simp_all [PMlsEpochSecret0LabelTag] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PMlsEpochSecret0LabelTag] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PMlsEpochSecret0LabelTag] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PMlsEpochSecret0LabelTag] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

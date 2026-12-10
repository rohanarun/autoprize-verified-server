-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1741)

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
  | ((intros; simp_all [PMlsEpochSecret6ExportTag]; done); done)
  | ((intros; simp_all [PMlsEpochSecret6ExportTag] <;> omega); done)
  | ((intros; simp [PMlsEpochSecret6ExportTag, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PMlsEpochSecret6ExportTag] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PMlsEpochSecret6ExportTag] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PMlsEpochSecret6ExportTag] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PMlsEpochSecret6ExportTag at *; omega); done)
  | ((intros; unfold PMlsEpochSecret6ExportTag at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PMlsEpochSecret6ExportTag]); done)
  | ((intro a; induction a <;> simp_all [PMlsEpochSecret6ExportTag] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PMlsEpochSecret6ExportTag] | cons x xs ih => simp_all [PMlsEpochSecret6ExportTag] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PMlsEpochSecret6ExportTag] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PMlsEpochSecret6ExportTag] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PMlsEpochSecret6ExportTag] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

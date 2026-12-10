-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1719)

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
  | ((intros; simp_all [PJwtCekDerive0LabelTag]; done); done)
  | ((intros; simp_all [PJwtCekDerive0LabelTag] <;> omega); done)
  | ((intros; simp [PJwtCekDerive0LabelTag, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PJwtCekDerive0LabelTag] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PJwtCekDerive0LabelTag] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PJwtCekDerive0LabelTag] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PJwtCekDerive0LabelTag at *; omega); done)
  | ((intros; unfold PJwtCekDerive0LabelTag at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PJwtCekDerive0LabelTag]); done)
  | ((intro a; induction a <;> simp_all [PJwtCekDerive0LabelTag] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PJwtCekDerive0LabelTag] | cons x xs ih => simp_all [PJwtCekDerive0LabelTag] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PJwtCekDerive0LabelTag] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PJwtCekDerive0LabelTag] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PJwtCekDerive0LabelTag] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

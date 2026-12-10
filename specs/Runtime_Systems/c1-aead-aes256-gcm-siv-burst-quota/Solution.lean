-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1483)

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
  | ((intros; simp_all [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply]; done); done)
  | ((intros; simp_all [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] <;> omega); done)
  | ((intros; simp [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PAes256GcmSiv7CanEncrypt PAes256GcmSiv7Apply at *; omega); done)
  | ((intros; unfold PAes256GcmSiv7CanEncrypt PAes256GcmSiv7Apply at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply]); done)
  | ((intro a; induction a <;> simp_all [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] | cons x xs ih => simp_all [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PAes256GcmSiv7CanEncrypt, PAes256GcmSiv7Apply] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

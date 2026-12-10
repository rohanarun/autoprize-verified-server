-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1480)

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
  | ((intros; simp_all [PAes128Gcm6Encode]; done); done)
  | ((intros; simp_all [PAes128Gcm6Encode] <;> omega); done)
  | ((intros; simp [PAes128Gcm6Encode, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PAes128Gcm6Encode] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PAes128Gcm6Encode] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PAes128Gcm6Encode] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PAes128Gcm6Encode at *; omega); done)
  | ((intros; unfold PAes128Gcm6Encode at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PAes128Gcm6Encode]); done)
  | ((intro a; induction a <;> simp_all [PAes128Gcm6Encode] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PAes128Gcm6Encode] | cons x xs ih => simp_all [PAes128Gcm6Encode] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PAes128Gcm6Encode] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PAes128Gcm6Encode] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PAes128Gcm6Encode] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

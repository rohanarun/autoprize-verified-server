-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1591)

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
  | ((intros; simp_all [PQuicInitialAead8InRange]; done); done)
  | ((intros; simp_all [PQuicInitialAead8InRange] <;> omega); done)
  | ((intros; simp [PQuicInitialAead8InRange, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PQuicInitialAead8InRange] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PQuicInitialAead8InRange] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PQuicInitialAead8InRange] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PQuicInitialAead8InRange at *; omega); done)
  | ((intros; unfold PQuicInitialAead8InRange at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PQuicInitialAead8InRange]); done)
  | ((intro a; induction a <;> simp_all [PQuicInitialAead8InRange] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PQuicInitialAead8InRange] | cons x xs ih => simp_all [PQuicInitialAead8InRange] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PQuicInitialAead8InRange] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PQuicInitialAead8InRange] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PQuicInitialAead8InRange] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1774)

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
  | ((intros; simp_all [PNoiseIkpsk2Mix2Blocks]; done); done)
  | ((intros; simp_all [PNoiseIkpsk2Mix2Blocks] <;> omega); done)
  | ((intros; simp [PNoiseIkpsk2Mix2Blocks, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PNoiseIkpsk2Mix2Blocks] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PNoiseIkpsk2Mix2Blocks] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PNoiseIkpsk2Mix2Blocks] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PNoiseIkpsk2Mix2Blocks at *; omega); done)
  | ((intros; unfold PNoiseIkpsk2Mix2Blocks at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PNoiseIkpsk2Mix2Blocks]); done)
  | ((intro a; induction a <;> simp_all [PNoiseIkpsk2Mix2Blocks] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PNoiseIkpsk2Mix2Blocks] | cons x xs ih => simp_all [PNoiseIkpsk2Mix2Blocks] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PNoiseIkpsk2Mix2Blocks] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PNoiseIkpsk2Mix2Blocks] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PNoiseIkpsk2Mix2Blocks] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

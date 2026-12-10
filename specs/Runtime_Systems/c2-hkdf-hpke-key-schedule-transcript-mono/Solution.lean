-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1717)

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
  | ((intros; simp_all [PHpkeKeySchedule3TranscriptLen]; done); done)
  | ((intros; simp_all [PHpkeKeySchedule3TranscriptLen] <;> omega); done)
  | ((intros; simp [PHpkeKeySchedule3TranscriptLen, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PHpkeKeySchedule3TranscriptLen] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PHpkeKeySchedule3TranscriptLen] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PHpkeKeySchedule3TranscriptLen] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PHpkeKeySchedule3TranscriptLen at *; omega); done)
  | ((intros; unfold PHpkeKeySchedule3TranscriptLen at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PHpkeKeySchedule3TranscriptLen]); done)
  | ((intro a; induction a <;> simp_all [PHpkeKeySchedule3TranscriptLen] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PHpkeKeySchedule3TranscriptLen] | cons x xs ih => simp_all [PHpkeKeySchedule3TranscriptLen] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PHpkeKeySchedule3TranscriptLen] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PHpkeKeySchedule3TranscriptLen] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PHpkeKeySchedule3TranscriptLen] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1555)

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
  | ((intros; simp_all [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply]; done); done)
  | ((intros; simp_all [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] <;> omega); done)
  | ((intros; simp [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold POcb3Aes2567CanEncrypt POcb3Aes2567Apply at *; omega); done)
  | ((intros; unfold POcb3Aes2567CanEncrypt POcb3Aes2567Apply at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply]); done)
  | ((intro a; induction a <;> simp_all [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] | cons x xs ih => simp_all [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [POcb3Aes2567CanEncrypt, POcb3Aes2567Apply] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

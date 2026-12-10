-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1676)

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
  | ((intros; simp_all [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply]; done); done)
  | ((intros; simp_all [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] <;> omega); done)
  | ((intros; simp [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PXchacha20Poly13057CanEncrypt PXchacha20Poly13057Apply at *; omega); done)
  | ((intros; unfold PXchacha20Poly13057CanEncrypt PXchacha20Poly13057Apply at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply]); done)
  | ((intro a; induction a <;> simp_all [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] | cons x xs ih => simp_all [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PXchacha20Poly13057CanEncrypt, PXchacha20Poly13057Apply] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

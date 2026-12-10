-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1673)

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
  | ((intros; simp_all [PWgTransportAead0Nonce]; done); done)
  | ((intros; simp_all [PWgTransportAead0Nonce] <;> omega); done)
  | ((intros; simp [PWgTransportAead0Nonce, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PWgTransportAead0Nonce] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PWgTransportAead0Nonce] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PWgTransportAead0Nonce] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PWgTransportAead0Nonce at *; omega); done)
  | ((intros; unfold PWgTransportAead0Nonce at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PWgTransportAead0Nonce]); done)
  | ((intro a; induction a <;> simp_all [PWgTransportAead0Nonce] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PWgTransportAead0Nonce] | cons x xs ih => simp_all [PWgTransportAead0Nonce] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PWgTransportAead0Nonce] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PWgTransportAead0Nonce] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PWgTransportAead0Nonce] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

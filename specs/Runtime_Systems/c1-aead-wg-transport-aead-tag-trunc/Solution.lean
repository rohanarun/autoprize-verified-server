-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1675)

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
  | ((intros; simp_all [PWgTransportAead4PlainLen]; done); done)
  | ((intros; simp_all [PWgTransportAead4PlainLen] <;> omega); done)
  | ((intros; simp [PWgTransportAead4PlainLen, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PWgTransportAead4PlainLen] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PWgTransportAead4PlainLen] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PWgTransportAead4PlainLen] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PWgTransportAead4PlainLen at *; omega); done)
  | ((intros; unfold PWgTransportAead4PlainLen at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PWgTransportAead4PlainLen]); done)
  | ((intro a; induction a <;> simp_all [PWgTransportAead4PlainLen] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PWgTransportAead4PlainLen] | cons x xs ih => simp_all [PWgTransportAead4PlainLen] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PWgTransportAead4PlainLen] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PWgTransportAead4PlainLen] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PWgTransportAead4PlainLen] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

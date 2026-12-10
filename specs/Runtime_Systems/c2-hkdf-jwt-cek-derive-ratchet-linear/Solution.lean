-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1737)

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
  | ((intros; simp_all [PJwtCekDerive8RatchetGen]; done); done)
  | ((intros; simp_all [PJwtCekDerive8RatchetGen] <;> omega); done)
  | ((intros; simp [PJwtCekDerive8RatchetGen, Bool.and_eq_true, decide_eq_true_eq] at * <;> omega); done)
  | ((intros; simp only [PJwtCekDerive8RatchetGen] at *; split at * <;> simp_all <;> omega); done)
  | ((intros; simp only [PJwtCekDerive8RatchetGen] at *; split <;> simp_all <;> omega); done)
  | ((intros; simp only [PJwtCekDerive8RatchetGen] at *; (repeat' split) <;> simp_all <;> omega); done)
  | ((intros; unfold PJwtCekDerive8RatchetGen at *; omega); done)
  | ((intros; unfold PJwtCekDerive8RatchetGen at *; simp_all <;> omega); done)
  | ((intros; simp_all (config := {decide := true}) [PJwtCekDerive8RatchetGen]); done)
  | ((intro a; induction a <;> simp_all [PJwtCekDerive8RatchetGen] <;> omega); done)
  | ((intro a; induction a with | nil => simp_all [PJwtCekDerive8RatchetGen] | cons x xs ih => simp_all [PJwtCekDerive8RatchetGen] <;> omega); done)
  | ((intro a b; induction b <;> simp_all [PJwtCekDerive8RatchetGen] <;> omega); done)
  | ((intro a b; induction a generalizing b <;> simp_all [PJwtCekDerive8RatchetGen] <;> omega); done)
  | ((intro a; induction a <;> intros <;> simp_all [PJwtCekDerive8RatchetGen] <;> (try split at *) <;> simp_all <;> omega); done)
  | ((intros; simp_all; omega); done)
  | ((intros; constructor <;> intros <;> simp_all <;> omega); done)
  | (decide; done)

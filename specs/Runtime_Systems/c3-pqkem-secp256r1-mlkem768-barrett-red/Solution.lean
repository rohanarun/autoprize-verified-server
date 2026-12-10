-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1343)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement

  first
  | omega
  | decide
  | (intros; omega)
  | (intros; simp_all)
  | (intros; simp_all; omega)
  | (intros; constructor <;> intros <;> omega)
  | (intros; simp only [*] at * <;> omega)
  | (intros; subst_vars; omega)
  | (intros; simp_all <;> omega)
  | (intros; rfl)
  | (intros; decide)
  | trivial

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #279)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro win r hr
  cases hr with
  | base =>
    refine ⟨by simp, ?_⟩
    intro e he
    simp [canDecrypt] at he
    subst he
    simp
  | rot h =>
    rename_i r0
    refine ⟨by simp [rotateRing], ?_⟩
    intro e he
    simp only [canDecrypt, rotateRing, List.mem_cons, List.mem_filter, decide_eq_true_eq] at he
    simp only [rotateRing]
    rcases he with he | ⟨_, he⟩ <;> omega

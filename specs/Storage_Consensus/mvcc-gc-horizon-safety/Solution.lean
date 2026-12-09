-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #429)

import Spec
open Autoprize

theorem survive_of_visible (minSnap snap : Nat) (v : MvccVer)
    (hle : minSnap ≤ snap) (hvis : isVisible snap v) :
    surviveGC minSnap v = true := by
  obtain ⟨xmin, xmax⟩ := v
  cases xmax with
  | none => rfl
  | some d =>
    first
    | (simp only [isVisible] at hvis
       simp only [surviveGC, decide_eq_true_eq]
       obtain ⟨_, h2⟩ := hvis
       exact Nat.le_trans hle (Nat.le_of_lt h2))
    | (simp [isVisible] at hvis
       simp [surviveGC]
       omega)
    | grind [isVisible, surviveGC]

theorem solution : Statement := by
  intro versions minSnap snap v hle hmem hvis
  rw [List.mem_filter]
  exact ⟨hmem, survive_of_visible minSnap snap v hle hvis⟩

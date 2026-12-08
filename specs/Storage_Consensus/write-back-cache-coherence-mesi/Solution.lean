-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #109)

import Spec
import Init
import Std

open Autoprize

theorem solution : Autoprize.Statement := by
  intro n initVal s reach
  induction reach with
  | init => simp [initState]
  | step _ transition ih =>
    obtain ⟨exclusive, clean⟩ := ih
    cases transition <;> constructor <;> intros <;> dsimp at * <;> grind

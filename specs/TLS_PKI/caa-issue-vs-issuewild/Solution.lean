-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #776)

import Spec
open Autoprize

theorem part1 (a b : Nat) (h : a ≠ b) :
    caaAllows true a [{ tag := CAATag.issue, caId := some a }, { tag := CAATag.issuewild, caId := some b }] = false := by
  have h' : b ≠ a := fun e => h e.symm
  first
    | (simp [caaAllows, hasIssueWild, List.any, h']; done)
    | (simp [caaAllows, hasIssueWild, List.any]; omega)
    | grind [caaAllows, hasIssueWild, List.any]

theorem part2 (a : Nat) (rrs : List CAARec) (h : hasIssueWild rrs = false) :
    caaAllows true a rrs = caaAllows false a rrs := by
  first
    | (simp [caaAllows, h]; done)
    | (unfold caaAllows; rw [h]; rfl)
    | grind [caaAllows]

theorem solution : Statement := ⟨part1, part2⟩

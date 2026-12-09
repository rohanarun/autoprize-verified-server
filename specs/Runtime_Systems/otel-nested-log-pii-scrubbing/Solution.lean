-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1160)

import Spec
open Autoprize

mutual
theorem clean_node (sens : List Nat) (rv : Nat) : ∀ n : LogNode, cleanNode sens rv (scrubNode sens rv n)
  | .leaf v => by simp [scrubNode, cleanNode]
  | .obj es => by
      simp only [scrubNode, cleanNode]
      exact clean_entries sens rv es
theorem clean_entries (sens : List Nat) (rv : Nat) :
    ∀ es : List (Nat × LogNode), cleanEntries sens rv (scrubEntries sens rv es)
  | [] => by simp [scrubEntries, cleanEntries]
  | (k, v) :: rest => by
      simp only [scrubEntries, cleanEntries]
      refine ⟨?_, clean_entries sens rv rest⟩
      by_cases hk : sens.contains k = true
      · rw [if_pos hk, if_pos hk]
      · rw [if_neg hk, if_neg hk]
        exact clean_node sens rv v
end

theorem solution : Autoprize.Statement := by
  intro sens rv node
  exact clean_node sens rv node

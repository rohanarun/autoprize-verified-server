-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #552)

import Spec
open Autoprize

theorem solution : Statement := by
  refine ⟨?_, ?_⟩
  · intro bits
    simp [validHuffmanPad, List.all_eq_true]
  · intro n hn
    simp only [validHuffmanPad, Bool.and_eq_false_iff, decide_eq_false_iff_not, List.length_replicate]
    left
    omega

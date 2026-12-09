-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #733)

import Spec
open Autoprize

theorem solution : Statement := by
  intro now entries
  refine ⟨?_, ?_⟩
  · unfold gcEntries
    exact List.length_filter_le _ _
  · intro e
    unfold gcEntries
    simp [List.mem_filter]

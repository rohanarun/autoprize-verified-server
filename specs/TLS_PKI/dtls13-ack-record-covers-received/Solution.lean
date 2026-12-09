-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #646)

import Spec
open Autoprize

theorem solution : Statement := by
  intro pending acked r
  refine ⟨List.length_filter_le _ _, ?_⟩
  simp [pruneQueue, List.mem_filter]

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1039)

import Spec

namespace Autoprize

end Autoprize

theorem solution : Autoprize.Statement := by
  intro horizon snapTs vs hle
  refine ⟨?_, ?_⟩
  · show (vs.filter (fun v => decide (horizon ≤ v.commitTs))).length ≤ vs.length
    exact List.length_filter_le _ _
  · intro v hv hh _
    show v ∈ vs.filter (fun v => decide (horizon ≤ v.commitTs))
    simp only [List.mem_filter]
    exact ⟨hv, by simpa using hh⟩

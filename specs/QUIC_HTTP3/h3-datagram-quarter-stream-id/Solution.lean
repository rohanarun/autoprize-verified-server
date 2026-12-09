-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #693)

import Spec
open Autoprize

theorem solution : Statement := by
  refine ⟨fun q => ⟨?_, ?_⟩, fun sid h => ?_⟩
  · show 4 * q % 4 = 0
    omega
  · show 4 * q / 4 = q
    omega
  · have h' : sid % 4 = 0 := h
    show 4 * (sid / 4) = sid
    omega

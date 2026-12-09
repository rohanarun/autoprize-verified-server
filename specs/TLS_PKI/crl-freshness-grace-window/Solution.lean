-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #632)

import Spec
open Autoprize

theorem solution : Statement := by
  refine ⟨?_, ?_⟩
  · intro g1 g2 now t n hg h
    unfold crlFreshWithGrace at *
    omega
  · intro now t n
    unfold crlFreshWithGrace
    constructor
    · intro h; omega
    · intro h; omega

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #737)

import Spec
open Autoprize

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro base r h; unfold relToAbs; omega
  · intro base r p h; unfold relToAbs postBaseToAbs; omega
  · intro base r1 r2 h1 h2 h; unfold relToAbs at h; omega
  · intro base p1 p2 h; unfold postBaseToAbs at h; omega

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #781)

import Spec
open Autoprize

theorem solution : Statement := by
  refine ⟨?_, ?_⟩
  · intro code
    unfold httpToGrpcStatus
    split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> decide
  · unfold httpToGrpcStatus
    decide

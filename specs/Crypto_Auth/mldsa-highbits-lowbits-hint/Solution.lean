-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #90)

import Spec

open Autoprize

theorem solution : Autoprize.Statement := by
  intro r lo hi
  unfold q at hi
  simp only [decompose, power2Round, modPM, gamma2, q, Int.reduceMul,
    Int.reduceDiv, Int.reduceSub]
  by_cases g : r % 190464 > 95232 <;> by_cases p : r % 8192 > 4096 <;>
    simp only [g,p,ite_true,ite_false] <;> split <;> dsimp <;> omega

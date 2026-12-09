-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #761)

import Spec
open Autoprize

theorem solution : Statement := by
  intro bl1 bl2 ip
  unfold allowedByList
  induction bl1 with
  | nil => simp
  | cons r rest ih => simp only [List.cons_append, List.all_cons, ih, Bool.and_assoc]

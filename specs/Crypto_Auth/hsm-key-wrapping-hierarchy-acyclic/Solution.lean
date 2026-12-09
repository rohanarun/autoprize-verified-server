-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #782)

import Spec
open Autoprize

theorem hsmWrapTrans_rank_lt {a b : KeyTier} (h : WrapTrans a b) : tierRank b < tierRank a := by
  induction h with
  | single hc => exact hc
  | trans hc _ ih =>
    unfold canWrap at hc
    omega

theorem solution : Statement := by
  intro a b
  refine ⟨fun h => ?_, fun h1 h2 => ?_⟩
  · have := hsmWrapTrans_rank_lt h
    omega
  · have := hsmWrapTrans_rank_lt h1
    have := hsmWrapTrans_rank_lt h2
    omega

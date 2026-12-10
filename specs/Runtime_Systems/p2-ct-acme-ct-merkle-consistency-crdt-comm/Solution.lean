-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2146)

import Spec
open Autoprize

theorem join_comm_helper (a b : Nat) : max a b = max b a := by
  omega

theorem solution : Statement := by
  intro a b
  unfold PCtMerkleConsistency6Join
  exact join_comm_helper a b

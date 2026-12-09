-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #431)

import Spec
open Autoprize

theorem raftStep_term_le {a b : RaftNode} (h : RaftStep a b) :
    a.currentTerm ≤ b.currentTerm := by
  cases h with
  | startElection i => exact Nat.le_succ _
  | discoverHigherTerm t ht => exact Nat.le_of_lt ht
  | grantVote c hv => exact Nat.le_refl _
  | winElection hr => exact Nat.le_refl _

theorem raftReach_term_le {a b : RaftNode} (h : RaftReach a b) :
    a.currentTerm ≤ b.currentTerm := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ hs ih => exact Nat.le_trans ih (raftStep_term_le hs)

theorem solution : Statement := by
  intro s1 s2 h
  exact raftReach_term_le h

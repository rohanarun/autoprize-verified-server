-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1587)

import Spec
open Autoprize

theorem foldl_append_single (msgs : List Nat) (m : Nat) :
    List.foldl (fun acc x => acc + x) 0 (msgs ++ [m]) =
      List.foldl (fun acc x => acc + x) 0 msgs + m := by
  rw [List.foldl_append]
  simp only [List.foldl_cons, List.foldl_nil]

theorem solution : Statement := by
  intro msgs m hm
  unfold PQuicV2Salt3TranscriptLen
  rw [foldl_append_single]
  omega

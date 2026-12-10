-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1805)

import Spec
open Autoprize

theorem foldl_append_single (msgs : List Nat) (m : Nat) :
    PTls13ExporterSecret3TranscriptLen (msgs ++ [m]) =
      PTls13ExporterSecret3TranscriptLen msgs + m := by
  unfold PTls13ExporterSecret3TranscriptLen
  simp only [List.foldl_append, List.foldl_cons, List.foldl_nil]

theorem solution : Statement := by
  intro msgs m hm
  rw [foldl_append_single]
  omega

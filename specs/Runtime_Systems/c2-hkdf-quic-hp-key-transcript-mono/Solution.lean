-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1649)

import Spec
open Autoprize

theorem transcript_append_single (msgs : List Nat) (m : Nat) :
    PQuicHpKey3TranscriptLen (msgs ++ [m]) = PQuicHpKey3TranscriptLen msgs + m := by
  unfold PQuicHpKey3TranscriptLen
  rw [List.foldl_append]
  simp only [List.foldl_cons, List.foldl_nil]

theorem solution : Statement := by
  intro msgs m hm
  rw [transcript_append_single]
  omega

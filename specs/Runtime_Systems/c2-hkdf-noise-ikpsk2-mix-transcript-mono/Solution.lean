-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1564)

import Spec
open Autoprize

theorem transcript_len_append_singleton (msgs : List Nat) (m : Nat) :
    PNoiseIkpsk2Mix3TranscriptLen (msgs ++ [m]) = PNoiseIkpsk2Mix3TranscriptLen msgs + m := by
  unfold PNoiseIkpsk2Mix3TranscriptLen
  rw [List.foldl_append]
  simp only [List.foldl_cons, List.foldl_nil]

theorem solution : Statement := by
  intro msgs m hm
  rw [transcript_len_append_singleton]
  omega

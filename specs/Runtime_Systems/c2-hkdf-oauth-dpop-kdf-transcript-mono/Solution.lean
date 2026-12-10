-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1645)

import Spec
open Autoprize

theorem transcript_append_single (msgs : List Nat) (m : Nat) :
    POauthDpopKdf3TranscriptLen (msgs ++ [m]) = POauthDpopKdf3TranscriptLen msgs + m := by
  unfold POauthDpopKdf3TranscriptLen
  simp only [List.foldl_append, List.foldl_cons, List.foldl_nil]

theorem solution : Statement := by
  intro msgs m hm
  rw [transcript_append_single]
  omega

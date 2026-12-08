-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #129)

import Spec
open Autoprize

theorem drop_ne_pass : Verdict.drop ≠ Verdict.pass := by
  intro h
  cases h

theorem filter_blocked (bl al : List Nat) (ip : Nat) (hb : ip ∈ bl) :
    xdpFilter bl al ip = .drop := by
  unfold xdpFilter
  rw [if_pos hb]

theorem filter_allowed (bl al : List Nat) (ip : Nat) (hb : ip ∉ bl) (ha : ip ∈ al) :
    xdpFilter bl al ip = .pass := by
  unfold xdpFilter
  rw [if_neg hb, if_pos ha]

theorem filter_default (bl al : List Nat) (ip : Nat) (hb : ip ∉ bl) (ha : ip ∉ al) :
    xdpFilter bl al ip = .drop := by
  unfold xdpFilter
  rw [if_neg hb, if_neg ha]

theorem solution : Statement := by
  intro bl al ip
  refine ⟨filter_blocked bl al ip, ?_⟩
  constructor
  · intro h
    by_cases hb : ip ∈ bl
    · rw [filter_blocked bl al ip hb] at h
      exact absurd h drop_ne_pass
    · by_cases ha : ip ∈ al
      · exact ⟨hb, ha⟩
      · rw [filter_default bl al ip hb ha] at h
        exact absurd h drop_ne_pass
  · intro ⟨hb, ha⟩
    exact filter_allowed bl al ip hb ha

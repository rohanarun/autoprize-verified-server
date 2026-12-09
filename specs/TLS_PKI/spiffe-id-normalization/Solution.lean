-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #777)

import Spec
open Autoprize

theorem decode_encode (sid : SpiffeID) (h : validSpiffeID sid = true) :
    decodeSpiffe (encodeSpiffe sid) = some sid := by
  cases sid with
  | mk td segs =>
    first
    | (simp only [encodeSpiffe, decodeSpiffe]; rw [if_pos h])
    | simp [encodeSpiffe, decodeSpiffe, h]
    | (unfold encodeSpiffe decodeSpiffe; simp [h])

theorem encode_inj (sid1 sid2 : SpiffeID) (h : encodeSpiffe sid1 = encodeSpiffe sid2) :
    sid1 = sid2 := by
  cases sid1 with
  | mk td1 segs1 =>
    cases sid2 with
    | mk td2 segs2 =>
      simp only [encodeSpiffe] at h
      injection h with h1 h2
      subst h1
      subst h2
      rfl

theorem solution : Statement := ⟨decode_encode, encode_inj⟩

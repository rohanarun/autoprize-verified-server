-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #392)

import Spec
open Autoprize

namespace Autoprize

theorem enc_mod_tag (c : StreamClass) (seq : Nat) :
    encodeStreamId c seq % 4 = classTag c := by
  unfold encodeStreamId
  cases c <;> simp only [classTag] <;> omega

theorem enc_div_tag (c : StreamClass) (seq : Nat) :
    encodeStreamId c seq / 4 = seq := by
  unfold encodeStreamId
  cases c <;> simp only [classTag] <;> omega

theorem decode_encode (c : StreamClass) (seq : Nat) :
    decodeStreamId (encodeStreamId c seq) = (c, seq) := by
  unfold decodeStreamId
  rw [enc_mod_tag c seq, enc_div_tag c seq]
  cases c <;> first | rfl | decide | simp [classTag]

theorem decode_snd (sid : Nat) : (decodeStreamId sid).2 = sid / 4 := rfl

theorem tag_decode (sid : Nat) : classTag (decodeStreamId sid).1 = sid % 4 := by
  have h : sid % 4 = 0 ∨ sid % 4 = 1 ∨ sid % 4 = 2 ∨ sid % 4 = 3 := by omega
  rcases h with h | h | h | h <;>
    first
    | (simp only [decodeStreamId, h, classTag])
    | (simp [decodeStreamId, h, classTag])
    | (rw [h]; simp [decodeStreamId, h, classTag])

theorem encode_decode (sid : Nat) :
    encodeStreamId (decodeStreamId sid).1 (decodeStreamId sid).2 = sid := by
  unfold encodeStreamId
  rw [tag_decode sid, decode_snd sid]
  omega

theorem encode_inj (c1 : StreamClass) (s1 : Nat) (c2 : StreamClass) (s2 : Nat)
    (h : encodeStreamId c1 s1 = encodeStreamId c2 s2) : c1 = c2 ∧ s1 = s2 := by
  have h2 := congrArg decodeStreamId h
  rw [decode_encode c1 s1, decode_encode c2 s2] at h2
  injection h2 with ha hb
  exact ⟨ha, hb⟩

end Autoprize

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro c seq
    exact decode_encode c seq
  · intro sid
    exact encode_decode sid
  · intro c1 s1 c2 s2 h
    exact encode_inj c1 s1 c2 s2 h

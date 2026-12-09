-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #538)

import Spec
open Autoprize

/-! Proof for autoprize challenge `quic-varint-frame-length-bounds`.
  Induction on the frame list; `simp` unfolds one `decodeFrames` step on the encoded cons. -/

theorem encodeFrames_cons (t : Nat) (p : List Nat) (fs : List (Nat × List Nat)) :
    encodeFrames ((t, p) :: fs) = t :: p.length :: (p ++ encodeFrames fs) := by
  simp [encodeFrames, encodeFrame]

theorem solution : Statement := by
  intro fs
  induction fs with
  | nil => simp [encodeFrames, decodeFrames]
  | cons f fs ih =>
    obtain ⟨t, p⟩ := f
    rw [encodeFrames_cons]
    simp [decodeFrames, ih]

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1115)

import Spec

namespace Autoprize

theorem flagByte_pos : ∀ b : Bool, ¬ (1 < flagByte b) := by
  intro b; cases b <;> simp [flagByte]

theorem flag_eq : ∀ b : Bool, (flagByte b == 1) = b := by
  intro b; cases b <;> rfl

theorem grpc_dec : ∀ (msgs : List GrpcMsg),
    decodeGrpc msgs.length (encodeGrpc msgs) = some msgs := by
  intro msgs
  induction msgs with
  | nil => decide
  | cons m ms ih =>
    have hfb : ¬ (1 < flagByte m.compressed) := flagByte_pos m.compressed
    have hge : ¬ ((m.payload ++ encodeGrpc ms).length < m.payload.length) := by
      simp only [List.length_append]; omega
    have hfe : (flagByte m.compressed == 1) = m.compressed := flag_eq m.compressed
    simp only [encodeGrpc, List.length_cons, decodeGrpc, if_neg hfb, if_neg hge,
      List.drop_left, List.take_left, ih, hfe]

theorem grpc_bad : ∀ (fuel flag len : Nat) (rest : List Nat), 2 ≤ flag →
    decodeGrpc (fuel + 1) (flag :: len :: rest) = none := by
  intro fuel flag len rest h
  have h1 : 1 < flag := by omega
  simp only [decodeGrpc, if_pos h1]

end Autoprize

theorem solution : Autoprize.Statement := by
  constructor
  · intro msgs; exact Autoprize.grpc_dec msgs
  · intro fuel flag len rest h; exact Autoprize.grpc_bad fuel flag len rest h

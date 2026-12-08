-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #59)

import Spec

open Autoprize

private def Invariant (s : State) : Prop :=
  (s.delivered.length ≤ s.sent.length ∧ s.delivered = s.sent.take s.delivered.length) ∧
  (∀ p ∈ s.inFlight, s.sent[p.seq]? = some p.byte) ∧
  (∀ i b, s.recvBuf i = some b → s.sent[i]? = some b)

private theorem append_preserves_byte {xs : List UInt8} {i : Nat} {b : UInt8}
    (h : xs[i]? = some b) (next : UInt8) : (xs ++ [next])[i]? = some b := by
  rw [List.getElem?_append_left (List.getElem?_eq_some_iff.mp h).choose]
  exact h

private theorem invariant_of_reachable {s : State} (h : Reachable s) : Invariant s := by
  induction h with
  | init => simp [Invariant, initState]
  | @step s _ _ hStep ih =>
    obtain ⟨hPrefix, flight, buf⟩ := ih
    cases hStep with
    | appSend b =>
      refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
      · exact Nat.le_trans hPrefix.1 (by simp)
      · exact hPrefix.2.trans (List.take_append_of_le_length hPrefix.1).symm
      · intro p hp
        exact append_preserves_byte (flight p hp) b
      · intro i v hv
        exact append_preserves_byte (buf i v hv) b
    | txPacket seq b hSent =>
      refine ⟨hPrefix, ?_, buf⟩
      intro p hp
      rcases List.mem_cons.mp hp with rfl | h
      · exact hSent
      · exact flight p h
    | netDrop p pre post hSplit =>
      refine ⟨hPrefix, ?_, buf⟩
      intro q hq
      apply flight
      rw [hSplit]
      rcases List.mem_append.mp hq with h | h
      · exact List.mem_append_left _ h
      · exact List.mem_append_right _ (List.mem_cons_of_mem _ h)
    | netDup p hp =>
      refine ⟨hPrefix, ?_, buf⟩
      intro q hq
      rcases List.mem_cons.mp hq with rfl | h
      · exact flight _ hp
      · exact flight _ h
    | recvPacket p hp =>
      refine ⟨hPrefix, flight, ?_⟩
      intro i b hb
      change (if i = p.seq then some p.byte else s.recvBuf i) = some b at hb
      split at hb
      · next heq => subst i; cases hb; exact flight _ hp
      · exact buf i b hb
    | deliverNext b hNext =>
      have hByte := buf _ _ hNext
      refine ⟨⟨?_, ?_⟩, flight, buf⟩
      · simpa using Nat.succ_le_of_lt (List.getElem?_eq_some_iff.mp hByte).choose
      · change s.delivered ++ [b] = s.sent.take (s.delivered ++ [b]).length
        simp only [List.length_append, List.length_singleton, List.take_add_one, hByte]
        exact congrArg (· ++ [b]) hPrefix.2

theorem solution : Autoprize.Statement :=
  fun _ h => (invariant_of_reachable h).1

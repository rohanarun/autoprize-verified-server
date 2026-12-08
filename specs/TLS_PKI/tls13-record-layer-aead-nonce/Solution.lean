-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: jrobert1430-cyber (proof #98)

import Spec
open Autoprize

private theorem xor_inj_right (iv a b : Nat) (h : iv ^^^ a = iv ^^^ b) : a = b := by
  apply Nat.eq_of_testBit_eq
  intro k
  have hk := congrArg (fun x => Nat.testBit x k) h
  simp only [Nat.testBit_xor] at hk
  cases Nat.testBit iv k <;> cases ha : Nat.testBit a k <;> cases hb : Nat.testBit b k <;>
    simp_all

private structure SafeInv (iv : Nat) (s : State) : Prop where
  hIv        : s.iv = iv
  hSentBound : ∀ r ∈ s.sent, (r.epoch < s.txEpoch ∨ (r.epoch = s.txEpoch ∧ r.seq < s.txSeq)) ∧ r.nonce = iv ^^^ r.seq
  hNetSub    : ∀ r ∈ s.net, r ∈ s.sent
  hDecSub    : ∀ r ∈ s.decrypted, r ∈ s.sent
  hDecBound  : ∀ r ∈ s.decrypted, r.epoch < s.rxEpoch ∨ (r.epoch = s.rxEpoch ∧ r.seq < s.rxNextSeq)
  hUnique    : UniqueEpochNonces s.sent
  hOrdered   : StrictlyOrderedDecrypted s.decrypted

private theorem inv_init (iv : Nat) : SafeInv iv (initState iv) where
  hIv := rfl
  hSentBound _ h := by cases h
  hNetSub _ h := by cases h
  hDecSub _ h := by cases h
  hDecBound _ h := by cases h
  hUnique := trivial
  hOrdered := trivial

private theorem inv_step {iv : Nat} {s s' : State} (hI : SafeInv iv s) (hS : Step s s') : SafeInv iv s' := by
  cases hS with
  | sendRecord payload _ =>
      unfold mkSendRecord
      refine ⟨hI.hIv, ?_, ?_, ?_, ?_, ?_, hI.hOrdered⟩
      · intro r hr
        simp only [List.mem_cons] at hr
        cases hr with
        | inl hEq =>
            subst hEq
            exact ⟨Or.inr ⟨rfl, Nat.lt_succ_self _⟩, by rw [hI.hIv]⟩
        | inr hMem =>
            have ⟨hb, hn⟩ := hI.hSentBound r hMem
            refine ⟨?_, hn⟩
            cases hb with
            | inl hlt => exact Or.inl hlt
            | inr hpair => exact Or.inr ⟨hpair.1, Nat.lt_succ_of_lt hpair.2⟩
      · intro r hr
        simp only [List.mem_cons] at hr ⊢
        cases hr with
        | inl hEq => exact Or.inl hEq
        | inr hMem => exact Or.inr (hI.hNetSub r hMem)
      · intro r hr
        exact List.mem_cons_of_mem _ (hI.hDecSub r hr)
      · exact hI.hDecBound
      · constructor
        · intro r' hr' hEp hNonce
          dsimp only at hEp hNonce
          have ⟨hb, hn⟩ := hI.hSentBound r' hr'
          have hSeqLt : r'.seq < s.txSeq := by
            cases hb with
            | inl hlt => omega
            | inr hpair => exact hpair.2
          have hXorEq : iv ^^^ r'.seq = iv ^^^ s.txSeq := by
            rw [← hn, hNonce, hI.hIv]
          have hSeqEq := xor_inj_right iv r'.seq s.txSeq hXorEq
          omega
        · exact hI.hUnique
  | txKeyUpdate =>
      refine ⟨hI.hIv, ?_, hI.hNetSub, hI.hDecSub, hI.hDecBound, hI.hUnique, hI.hOrdered⟩
      intro r hr
      dsimp only
      have ⟨hb, hn⟩ := hI.hSentBound r hr
      refine ⟨?_, hn⟩
      cases hb with
      | inl hlt => exact Or.inl (Nat.lt_succ_of_lt hlt)
      | inr hpair => exact Or.inl (by omega)
  | netDup r hMem =>
      refine ⟨hI.hIv, hI.hSentBound, ?_, hI.hDecSub, hI.hDecBound, hI.hUnique, hI.hOrdered⟩
      intro x hx
      simp only [List.mem_cons] at hx
      cases hx with
      | inl hEq => subst hEq; exact hI.hNetSub x hMem
      | inr hIn => exact hI.hNetSub x hIn
  | rxKeyUpdate =>
      refine ⟨hI.hIv, hI.hSentBound, hI.hNetSub, hI.hDecSub, ?_, hI.hUnique, hI.hOrdered⟩
      intro r hr
      dsimp only
      cases hI.hDecBound r hr with
      | inl hlt => exact Or.inl (Nat.lt_succ_of_lt hlt)
      | inr hpair => exact Or.inl (by omega)
  | recvRecord r hNet hEpoch hSeq _ =>
      refine ⟨hI.hIv, hI.hSentBound, hI.hNetSub, ?_, ?_, hI.hUnique, ?_⟩
      · intro x hx
        simp only [List.mem_cons] at hx
        cases hx with
        | inl hEq => subst hEq; exact hI.hNetSub x hNet
        | inr hIn => exact hI.hDecSub x hIn
      · intro x hx
        simp only [List.mem_cons] at hx
        cases hx with
        | inl hEq => subst hEq; dsimp only; exact Or.inr ⟨hEpoch, by omega⟩
        | inr hIn =>
            cases hI.hDecBound x hIn with
            | inl hlt => exact Or.inl hlt
            | inr hpair => exact Or.inr ⟨hpair.1, Nat.lt_succ_of_lt hpair.2⟩
      · constructor
        · intro r' hr'
          cases hI.hDecBound r' hr' with
          | inl hlt => exact Or.inl (by omega)
          | inr hpair => exact Or.inr ⟨by omega, by omega⟩
        · exact hI.hOrdered

private theorem inv_reachable {iv : Nat} {s : State} (hR : Reachable iv s) : SafeInv iv s := by
  induction hR with
  | init => exact inv_init iv
  | step _ hS ih => exact inv_step ih hS

theorem solution : Statement := by
  intro iv s hR
  have hI := inv_reachable hR
  exact ⟨hI.hUnique, hI.hOrdered, hI.hDecSub⟩
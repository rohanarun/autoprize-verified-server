-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #117)

import Spec
open Autoprize

namespace QuicProof

def Inv (s : State) : Prop :=
  (∀ pn ∈ s.acked, pn < s.nextPn) ∧
  (∀ pn ∈ s.lost, pn < s.nextPn) ∧
  (∀ pn, ¬ (pn ∈ s.acked ∧ pn ∈ s.lost)) ∧
  (∀ la, s.largestAcked = some la -> la < s.nextPn)

theorem inv_init : Inv initState := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro pn hp
    simp [initState] at hp
  · intro pn hp
    simp [initState] at hp
  · intro pn hp
    simp [initState] at hp
  · intro la hla
    simp [initState] at hla

theorem optMax_lt (o : Option Nat) (pn n : Nat)
    (ho : ∀ m, o = some m -> m < n) (hp : pn < n) : optMax o pn < n := by
  cases o with
  | none => exact hp
  | some m =>
    show max m pn < n
    have hm : m < n := ho m rfl
    rcases Nat.le_total m pn with h | h
    · rw [Nat.max_eq_right h]; exact hp
    · rw [Nat.max_eq_left h]; exact hm

theorem le_optMax (la pn : Nat) : la ≤ optMax (some la) pn := by
  show la ≤ max la pn
  exact Nat.le_max_left la pn

theorem inv_sendPkt (s : State) (h : Inv s) :
    Inv { s with nextPn := s.nextPn + 1 } := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩
  · show ∀ pn ∈ s.acked, pn < s.nextPn + 1
    intro pn hp
    exact Nat.lt_succ_of_lt (h1 pn hp)
  · show ∀ pn ∈ s.lost, pn < s.nextPn + 1
    intro pn hp
    exact Nat.lt_succ_of_lt (h2 pn hp)
  · show ∀ pn, ¬ (pn ∈ s.acked ∧ pn ∈ s.lost)
    exact h3
  · show ∀ la, s.largestAcked = some la -> la < s.nextPn + 1
    intro la hla
    exact Nat.lt_succ_of_lt (h4 la hla)

theorem inv_recvAck (s : State) (pn : Nat) (hSent : pn < s.nextPn)
    (hNotLost : pn ∉ s.lost) (h : Inv s) :
    Inv { s with
          largestAcked := some (optMax s.largestAcked pn)
          acked := pn :: s.acked } := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩
  · show ∀ x ∈ pn :: s.acked, x < s.nextPn
    intro x hx
    rcases List.mem_cons.mp hx with e | hx'
    · rw [e]; exact hSent
    · exact h1 x hx'
  · show ∀ x ∈ s.lost, x < s.nextPn
    exact h2
  · show ∀ x, ¬ (x ∈ pn :: s.acked ∧ x ∈ s.lost)
    intro x hx
    obtain ⟨ha, hl⟩ := hx
    rcases List.mem_cons.mp ha with e | ha'
    · rw [e] at hl; exact hNotLost hl
    · exact h3 x ⟨ha', hl⟩
  · show ∀ la, some (optMax s.largestAcked pn) = some la -> la < s.nextPn
    intro la hla
    have hla' : optMax s.largestAcked pn = la := Option.some.inj hla
    rw [← hla']
    exact optMax_lt s.largestAcked pn s.nextPn h4 hSent

theorem inv_declareLost (s : State) (pn la : Nat)
    (hLA : s.largestAcked = some la) (hGap : pn + 3 ≤ la)
    (hNotAcked : pn ∉ s.acked) (h : Inv s) :
    Inv { s with lost := pn :: s.lost } := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩
  · show ∀ x ∈ s.acked, x < s.nextPn
    exact h1
  · show ∀ x ∈ pn :: s.lost, x < s.nextPn
    intro x hx
    rcases List.mem_cons.mp hx with e | hx'
    · rw [e]
      have hl : la < s.nextPn := h4 la hLA
      omega
    · exact h2 x hx'
  · show ∀ x, ¬ (x ∈ s.acked ∧ x ∈ pn :: s.lost)
    intro x hx
    obtain ⟨ha, hl⟩ := hx
    rcases List.mem_cons.mp hl with e | hl'
    · rw [e] at ha; exact hNotAcked ha
    · exact h3 x ⟨ha, hl'⟩
  · show ∀ l, s.largestAcked = some l -> l < s.nextPn
    exact h4

theorem inv_step (s s' : State) (h : Inv s) (hs : Step s s') : Inv s' := by
  cases hs with
  | sendPkt => exact inv_sendPkt _ h
  | recvAck pn hSent hNotLost => exact inv_recvAck _ pn hSent hNotLost h
  | declareLost pn la hLA hGap hNotAcked =>
    exact inv_declareLost _ pn la hLA hGap hNotAcked h

theorem inv_reachable (s : State) (h : Reachable s) : Inv s := by
  induction h with
  | init => exact inv_init
  | step _ hst ih => exact inv_step _ _ ih hst

theorem step_mono (s s' : State) (hs : Step s s') (la : Nat)
    (h : s.largestAcked = some la) :
    ∃ la', s'.largestAcked = some la' ∧ la ≤ la' := by
  cases hs with
  | sendPkt => exact ⟨la, h, Nat.le_refl la⟩
  | recvAck pn hSent hNotLost =>
    refine ⟨optMax s.largestAcked pn, rfl, ?_⟩
    rw [h]
    exact le_optMax la pn
  | declareLost pn l hLA hGap hNotAcked => exact ⟨la, h, Nat.le_refl la⟩

theorem multi_mono (a c : State) (hm : MultiStep a c) :
    ∀ la, a.largestAcked = some la ->
      ∃ la', c.largestAcked = some la' ∧ la ≤ la' := by
  induction hm with
  | refl s => intro la h; exact ⟨la, h, Nat.le_refl la⟩
  | step hab _ ih =>
    intro la h
    obtain ⟨l1, h1, hle1⟩ := step_mono _ _ hab la h
    obtain ⟨l2, h2, hle2⟩ := ih l1 h1
    exact ⟨l2, h2, Nat.le_trans hle1 hle2⟩

end QuicProof

theorem solution : Statement := by
  refine ⟨?_, ?_⟩
  · intro s hs
    exact QuicProof.inv_reachable s hs
  · intro s s' la _ hm hla
    exact QuicProof.multi_mono s s' hm la hla

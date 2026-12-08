-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #398)

import Spec
open Autoprize

def PingInvAP (s : PingState) : Prop :=
  (∀ p ∈ s.pending, p < s.nextId) ∧
  (∀ p ∈ s.acked, p < s.nextId) ∧
  (∀ p, p ∈ s.pending -> p ∉ s.acked) ∧
  s.pending.Nodup ∧
  s.acked.Nodup

theorem pingInvAP_base : PingInvAP ({ nextId := 0, pending := [], acked := [] } : PingState) := by
  unfold PingInvAP
  simp

theorem apMemEraseNeOfNodup (l : List Nat) (a b : Nat) (hn : l.Nodup) (h : a ∈ l.erase b) :
    a ≠ b ∧ a ∈ l := by
  first
    | exact (List.Nodup.mem_erase_iff hn).mp h
    | grind

theorem apMemOfMemErase (l : List Nat) (a b : Nat) (h : a ∈ l.erase b) : a ∈ l := by
  first
    | exact List.mem_of_mem_erase h
    | grind

theorem apNodupErase (l : List Nat) (a : Nat) (hn : l.Nodup) : (l.erase a).Nodup := by
  first
    | exact List.Nodup.erase a hn
    | grind

theorem apSendCore (n : Nat) (pend ack : List Nat)
    (h1 : ∀ p ∈ pend, p < n) (h2 : ∀ p ∈ ack, p < n)
    (h3 : ∀ p, p ∈ pend -> p ∉ ack) (h4 : pend.Nodup) (h5 : ack.Nodup) :
    (∀ p ∈ n :: pend, p < n + 1) ∧
    (∀ p ∈ ack, p < n + 1) ∧
    (∀ p, p ∈ n :: pend -> p ∉ ack) ∧
    (n :: pend).Nodup ∧
    ack.Nodup := by
  refine ⟨?_, ?_, ?_, ?_, h5⟩
  · intro p hp
    rcases List.mem_cons.mp hp with hq | hp
    · omega
    · have := h1 p hp
      omega
  · intro p hp
    have := h2 p hp
    omega
  · intro p hp hpa
    rcases List.mem_cons.mp hp with hq | hp
    · have := h2 p hpa
      omega
    · exact h3 p hp hpa
  · refine List.nodup_cons.mpr ⟨?_, h4⟩
    intro hm
    have := h1 _ hm
    omega

theorem pingInvAP_send (s : PingState) (h : PingInvAP s) :
    PingInvAP ({ nextId := s.nextId + 1, pending := s.nextId :: s.pending, acked := s.acked } : PingState) := by
  unfold PingInvAP at h ⊢
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  exact apSendCore s.nextId s.pending s.acked h1 h2 h3 h4 h5

theorem pingInvAP_ack (s : PingState) (pid : Nat) (hm : pid ∈ s.pending) (h : PingInvAP s) :
    PingInvAP ({ nextId := s.nextId, pending := s.pending.erase pid, acked := pid :: s.acked } : PingState) := by
  unfold PingInvAP at h ⊢
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro p hp
    exact h1 p (apMemOfMemErase s.pending p pid hp)
  · intro p hp
    rcases List.mem_cons.mp hp with hq | hp
    · rw [hq]
      exact h1 _ hm
    · exact h2 p hp
  · intro p hp hpa
    have hp' := apMemEraseNeOfNodup s.pending p pid h4 hp
    rcases List.mem_cons.mp hpa with hq | hpa
    · exact hp'.1 hq
    · exact h3 p hp'.2 hpa
  · exact apNodupErase s.pending pid h4
  · exact List.nodup_cons.mpr ⟨h3 pid hm, h5⟩

theorem pingInvAP_reachable (s : PingState) (h : Reachable s) : PingInvAP s := by
  induction h with
  | base => exact pingInvAP_base
  | step _ hs ih =>
    cases hs with
    | sendPing => exact pingInvAP_send _ ih
    | recvAck pid hm => exact pingInvAP_ack _ pid hm ih

theorem solution : Statement := by
  intro s h
  exact pingInvAP_reachable s h

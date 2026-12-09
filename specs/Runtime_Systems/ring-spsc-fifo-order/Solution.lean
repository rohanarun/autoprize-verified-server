-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #503)

import Spec
open Autoprize

def FifoInv (cap : Nat) (s : FifoRing) : Prop :=
  s.cap = cap ∧ s.buf.length ≤ cap ∧ s.enqCount = s.deqCount + s.buf.length

theorem fifo_inv_init (cap : Nat) : FifoInv cap ⟨cap, [], 0, 0⟩ := by
  unfold FifoInv
  simp

theorem fifo_inv_step (cap : Nat) (s t : FifoRing) (h : FifoStep s t)
    (hs : FifoInv cap s) : FifoInv cap t := by
  cases h with
  | enq s v hCap =>
    unfold FifoInv at hs ⊢
    obtain ⟨h1, h2, h3⟩ := hs
    have hl : (s.buf ++ [v]).length = s.buf.length + 1 := by simp
    refine ⟨h1, ?_, ?_⟩
    · show (s.buf ++ [v]).length ≤ cap
      omega
    · show s.enqCount + 1 = s.deqCount + (s.buf ++ [v]).length
      omega
  | deq c e d v rest =>
    unfold FifoInv at hs ⊢
    obtain ⟨h1, h2, h3⟩ := hs
    have h1' : c = cap := h1
    have h2' : (v :: rest).length ≤ cap := h2
    have h3' : e = d + (v :: rest).length := h3
    have hl : (v :: rest).length = rest.length + 1 := by simp
    refine ⟨h1', ?_, ?_⟩
    · show rest.length ≤ cap
      omega
    · show e = d + 1 + rest.length
      omega

theorem fifo_inv_reach (cap : Nat) (s t : FifoRing) (h : FifoReach s t) :
    FifoInv cap s → FifoInv cap t := by
  induction h with
  | refl => exact fun hs => hs
  | step _ hstep ih => exact fun hs => fifo_inv_step cap _ _ hstep (ih hs)

theorem solution : Statement := by
  intro cap s h
  exact fifo_inv_reach cap _ _ h (fifo_inv_init cap)

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #627)

import Spec
open Autoprize

namespace SeqLockProof

theorem inv_step (s t : SeqLock) (hs : SeqStep s t)
    (h : s.writing = true ↔ s.seq % 2 = 1) :
    t.writing = true ↔ t.seq % 2 = 1 := by
  cases hs with
  | beginWrite hIdle =>
    rw [hIdle] at h
    have h' : ¬ s.seq % 2 = 1 := fun e => absurd (h.mpr e) (by decide)
    show true = true ↔ (s.seq + 1) % 2 = 1
    constructor
    · intro _; omega
    · intro _; rfl
  | endWrite hAct =>
    rw [hAct] at h
    have h' : s.seq % 2 = 1 := h.mp rfl
    show false = true ↔ (s.seq + 1) % 2 = 1
    constructor
    · intro e; exact absurd e (by decide)
    · intro _; omega

theorem inv_reach (a b : SeqLock) (h : SeqReach a b)
    (ha : a.writing = true ↔ a.seq % 2 = 1) :
    b.writing = true ↔ b.seq % 2 = 1 := by
  induction h with
  | refl => exact ha
  | step _ hs ih =>
    exact inv_step _ _ hs (by first | exact ih | exact ih ha)

end SeqLockProof

theorem solution : Statement := by
  intro s h
  have hi : s.writing = true ↔ s.seq % 2 = 1 :=
    SeqLockProof.inv_reach ⟨0, false⟩ s h (by first | decide | simp)
  refine ⟨hi, ?_⟩
  constructor
  · intro hw
    rw [hw] at hi
    have : ¬ s.seq % 2 = 1 := fun e => absurd (hi.mpr e) (by decide)
    omega
  · intro h0
    cases hw : s.writing
    · rfl
    · rw [hw] at hi
      have := hi.mp rfl
      omega

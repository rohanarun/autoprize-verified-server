-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #298)

import Spec
open Autoprize

theorem step_from_terminal (s s' : QuicConn)
    (hp : s.phase = .closing ∨ s.phase = .draining ∨ s.phase = .closed)
    (hs : Step s s') :
    s'.phase ≠ .handshake ∧ s'.phase ≠ .established ∧ s'.appFrames = s.appFrames := by
  cases hs with
  | completeHs h =>
    rcases hp with hp | hp | hp <;> rw [hp] at h <;> cases h
  | sendApp h =>
    rcases hp with hp | hp | hp <;> rw [hp] at h <;> cases h
  | enterClosing h =>
    rcases hp with hp | hp | hp <;> rw [hp] at h <;> rcases h with h | h <;> cases h
  | enterDraining h =>
    refine ⟨?_, ?_, rfl⟩ <;> simp
  | finishClose h =>
    refine ⟨?_, ?_, rfl⟩ <;> simp

theorem solution : Statement := by
  intro s s' _ hp hs
  exact step_from_terminal s s' hp hs

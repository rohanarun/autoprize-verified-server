-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #532)

import Spec
open Autoprize

theorem step_pres {a b : ReentrantMutex} (h : MutexStep a b) :
    (b.owner = none ↔ b.depth = 0) := by
  cases h with
  | lockFresh tid =>
    change (some tid = none ↔ 1 = 0)
    constructor
    · intro h
      exact absurd h (by simp)
    · intro h
      omega
  | lockReentrant tid d hPos =>
    change (some tid = none ↔ d + 1 = 0)
    constructor
    · intro h
      exact absurd h (by simp)
    · intro h
      omega
  | unlockNested tid d hGt =>
    change (some tid = none ↔ d - 1 = 0)
    constructor
    · intro h
      exact absurd h (by simp)
    · intro h
      omega
  | unlockLast tid =>
    change ((none : Option Nat) = none ↔ (0 : Nat) = 0)
    exact ⟨fun _ => rfl, fun _ => rfl⟩

theorem solution : Statement := by
  intro s h
  cases h
  · exact ⟨fun _ => rfl, fun _ => rfl⟩
  · rename_i hs
    exact step_pres hs

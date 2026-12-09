-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #520)

import Spec
open Autoprize

theorem inv_step (s t : RegBuf) (h : RegBufStep s t)
    (hi : s.pinnedCount > 0 → s.registered = true) :
    t.pinnedCount > 0 → t.registered = true := by
  cases h with
  | register hNot => intro _; rfl
  | pin hReg => intro _; rfl
  | unpin hPos => intro _; exact hi hPos
  | unregister hZero => intro h; exact absurd h (Nat.lt_irrefl 0)

theorem inv_reach (a s : RegBuf) (h : RegBufReach a s)
    (ha : a.pinnedCount > 0 → a.registered = true) :
    s.pinnedCount > 0 → s.registered = true := by
  induction h with
  | refl => exact ha
  | step _ hs ih => exact inv_step _ _ hs ih

theorem solution : Statement := by
  intro s h hpos
  exact inv_reach ⟨true, 0⟩ s h (fun _ => rfl) hpos

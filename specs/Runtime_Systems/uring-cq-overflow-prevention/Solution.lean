-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #447)

import Spec
open Autoprize

theorem cqGuard_inv (s0 s : CqGuardState) (h : CqGuardReach s0 s) :
    s.cqCap = s0.cqCap ∧
    (s0.inFlight + s0.cqPending ≤ s0.cqCap → s.inFlight + s.cqPending ≤ s.cqCap) := by
  induction h with
  | refl => exact ⟨rfl, fun h => h⟩
  | step _ hs ih =>
    obtain ⟨e, f⟩ := ih
    cases hs with
    | submit hR =>
      refine ⟨e, fun h0 => ?_⟩
      have := f h0
      dsimp only
      omega
    | complete hIn =>
      refine ⟨e, fun h0 => ?_⟩
      have := f h0
      dsimp only
      omega
    | reap hCq =>
      refine ⟨e, fun h0 => ?_⟩
      have := f h0
      dsimp only
      omega

theorem solution : Statement := by
  intro cap s h
  obtain ⟨e, f⟩ := cqGuard_inv _ _ h
  have e' : s.cqCap = cap := e
  have h0 : (⟨cap, 0, 0⟩ : CqGuardState).inFlight + (⟨cap, 0, 0⟩ : CqGuardState).cqPending
      ≤ (⟨cap, 0, 0⟩ : CqGuardState).cqCap := by
    show 0 + 0 ≤ cap
    omega
  have h1 := f h0
  constructor
  · omega
  · omega

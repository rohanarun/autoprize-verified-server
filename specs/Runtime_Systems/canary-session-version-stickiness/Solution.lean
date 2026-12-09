-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #824)

import Spec
open Autoprize

theorem route_pinned_active (v : AppVer) (canaryActive : Bool) (pct b : Nat)
    (h : isVerActive canaryActive v = true) :
    routeSession (some v) canaryActive pct b = v := by
  simp [routeSession, h]

theorem route_inactive_canary (pinned : Option AppVer) (pct b : Nat) :
    routeSession pinned false pct b = .stable := by
  cases pinned with
  | none => simp [routeSession]
  | some v => cases v <;> simp [routeSession, isVerActive]

theorem solution : Statement := by
  refine ⟨?_, ?_⟩
  · intro v canaryActive pct1 pct2 b1 b2 h
    refine ⟨route_pinned_active v canaryActive pct1 b1 h, ?_⟩
    rw [route_pinned_active v canaryActive pct1 b1 h, route_pinned_active v canaryActive pct2 b2 h]
  · intro pinned pct b
    exact route_inactive_canary pinned pct b

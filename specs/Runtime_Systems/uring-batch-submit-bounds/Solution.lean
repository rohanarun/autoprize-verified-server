-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #533)

import Spec
open Autoprize

theorem inv_step (lim : Nat) (s t : BatchUring) (h : BatchUringStep s t)
    (hs : s.maxInFlight = lim ∧ s.inFlight ≤ s.maxInFlight ∧
      s.sqReady + s.inFlight + s.completed = s.totalEnqueued) :
    t.maxInFlight = lim ∧ t.inFlight ≤ t.maxInFlight ∧
      t.sqReady + t.inFlight + t.completed = t.totalEnqueued := by
  obtain ⟨h1, h2, h3⟩ := hs
  cases h <;> refine ⟨h1, ?_, ?_⟩ <;> (try dsimp only) <;> omega

theorem inv_reach (lim : Nat) (s t : BatchUring) (h : BatchUringReach s t)
    (hs : s = ⟨lim, 0, 0, 0, 0⟩) :
    t.maxInFlight = lim ∧ t.inFlight ≤ t.maxInFlight ∧
      t.sqReady + t.inFlight + t.completed = t.totalEnqueued := by
  revert hs
  induction h with
  | refl =>
    intro hs
    subst hs
    exact ⟨rfl, Nat.zero_le _, rfl⟩
  | step _ hst ih =>
    intro hs
    exact inv_step lim _ _ hst (ih hs)

theorem solution : Statement := by
  intro lim s h
  obtain ⟨e1, e2, e3⟩ := inv_reach lim _ s h rfl
  exact ⟨by omega, e3⟩

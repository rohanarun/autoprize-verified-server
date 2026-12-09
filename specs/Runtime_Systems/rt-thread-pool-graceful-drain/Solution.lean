-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #491)

import Spec
open Autoprize

theorem step_preserves (a b : PoolState) (h : PoolStep a b) (ha : a.shuttingDown = true) :
    b.shuttingDown = true ∧
    b.queued + b.inFlight ≤ a.queued + a.inFlight ∧
    b.queued + b.inFlight + b.completed = a.queued + a.inFlight + a.completed := by
  cases h with
  | submit hOpen =>
    exact absurd (hOpen.symm.trans ha) (by decide)
  | beginShutdown => exact ⟨rfl, Nat.le_refl _, rfl⟩
  | dispatch hQ =>
    refine ⟨ha, ?_, ?_⟩
    all_goals first
      | omega
      | (dsimp only; omega)
      | (simp; omega)
      | simp
      | grind
  | complete hF =>
    refine ⟨ha, ?_, ?_⟩
    all_goals first
      | omega
      | (dsimp only; omega)
      | (simp; omega)
      | simp
      | grind

theorem reach_preserves (s1 s2 : PoolState) (hr : PoolReach s1 s2) (h1 : s1.shuttingDown = true) :
    s2.shuttingDown = true ∧
    s2.queued + s2.inFlight ≤ s1.queued + s1.inFlight ∧
    s2.queued + s2.inFlight + s2.completed = s1.queued + s1.inFlight + s1.completed := by
  induction hr with
  | refl => exact ⟨h1, Nat.le_refl _, rfl⟩
  | step _ hs ih =>
    obtain ⟨ha, hb, hc⟩ := ih
    obtain ⟨ha', hb', hc'⟩ := step_preserves _ _ hs ha
    exact ⟨ha', Nat.le_trans hb' hb, hc'.trans hc⟩

theorem solution : Statement := by
  intro s1 s2 h1 hr
  exact reach_preserves s1 s2 hr h1

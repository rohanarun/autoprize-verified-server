-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1159)

import Spec
open Autoprize

theorem p1 : ∀ f1 f3, RefreshReach f1 f3 → (∀ u, u ∈ f1.usedTokens → u < f1.activeToken) →
    ∀ u, u ∈ f3.usedTokens → u < f3.activeToken := by
  intro f1 f3 h
  induction h with
  | refl => exact id
  | step st _ ih =>
    intro hp
    apply ih
    cases st with
    | rotateValid hLive =>
      intro u hu
      rcases List.mem_cons.mp hu with rfl | hu
      · dsimp only; omega
      · have := hp u hu; dsimp only; omega
    | detectReuse tok hUsed => exact hp

theorem p2 : ∀ f1 f2, RefreshReach f1 f2 → f1.familyRevoked = true →
    f2.familyRevoked = true ∧ f2.activeToken = f1.activeToken := by
  intro f1 f2 h
  induction h with
  | refl => intro hr; exact ⟨hr, rfl⟩
  | step st _ ih =>
    intro hr
    cases st with
    | rotateValid hLive => rw [hr] at hLive; cases hLive
    | detectReuse tok hUsed =>
      have ⟨a, b⟩ := ih rfl
      exact ⟨a, b⟩

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_⟩
  · intro t0 f h
    exact p1 _ f h (fun u hu => by simp at hu)
  · intro f1 f2 hr h
    exact p2 f1 f2 h hr

-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1186)

import Spec
open Autoprize

def ArcInv (s : ArcObj) : Prop :=
  (s.payloadAlive = true ↔ s.strong > 0) ∧ (s.ctrlAlive = true ↔ (s.strong > 0 ∨ s.weak > 0))

theorem step_inv (s s' : ArcObj) (st : ArcStep s s') (h : ArcInv s) : ArcInv s' := by
  rcases s with ⟨sg, wk, pa, ca⟩
  unfold ArcInv at h ⊢
  cases st <;> (try dsimp only at h ⊢) <;> cases pa <;> cases ca <;> simp_all <;> omega

theorem reach_inv : ∀ s1 s, ArcReach s1 s → ArcInv s1 → ArcInv s := by
  intro s1 s h
  induction h with
  | refl => exact id
  | step _ st ih => intro h1; exact step_inv _ _ st (ih h1)

theorem solution : Autoprize.Statement := by
  intro s h
  exact reach_inv _ s h (by unfold ArcInv; simp)

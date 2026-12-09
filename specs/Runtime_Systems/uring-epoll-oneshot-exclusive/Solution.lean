-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #608)

import Spec
open Autoprize

def EInv (s : EpollFd) : Prop :=
  (s.armed = true ∧ s.activeOwners = 0) ∨ (s.armed = false ∧ s.activeOwners = 1)

theorem einv_init : EInv ⟨true, 0⟩ := Or.inl ⟨rfl, rfl⟩

theorem einv_dispatch (s : EpollFd) (hA : s.armed = true) (hi : EInv s) :
    EInv ⟨false, s.activeOwners + 1⟩ := by
  unfold EInv at hi ⊢
  rcases hi with ⟨_, h0⟩ | ⟨h1, _⟩
  · right
    refine ⟨rfl, ?_⟩
    show s.activeOwners + 1 = 1
    omega
  · rw [hA] at h1
    cases h1

theorem einv_rearm : EInv ⟨true, 0⟩ := Or.inl ⟨rfl, rfl⟩

theorem einv_step (s t : EpollFd) (h : EpollStep s t) (hi : EInv s) : EInv t := by
  cases h with
  | dispatch hA => exact einv_dispatch _ hA hi
  | rearm _ _ => exact einv_rearm

theorem einv_reach {a s : EpollFd} (h : EpollReach a s) (ha : EInv a) : EInv s := by
  induction h with
  | refl => exact ha
  | step _ h2 ih => exact einv_step _ _ h2 ih

theorem solution : Statement := by
  intro s h
  have hi : (s.armed = true ∧ s.activeOwners = 0) ∨ (s.armed = false ∧ s.activeOwners = 1) :=
    einv_reach h einv_init
  rcases hi with ⟨_, h2⟩ | ⟨h1, h2⟩
  · exact ⟨by omega, fun _ => h2⟩
  · refine ⟨by omega, ?_⟩
    intro h3
    rw [h1] at h3
    cases h3

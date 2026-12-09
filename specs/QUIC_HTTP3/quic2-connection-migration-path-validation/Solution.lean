-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1183)

import Spec
open Autoprize

def P (s : PathState) : Prop :=
  (s.validated = false → s.sentBytes ≤ 3 * s.recvBytes) ∧ (s.validated = true → s.challengeEchoed = true)

theorem step_P (s s' : PathState) (st : PathStep s s') (h : P s) : P s' := by
  obtain ⟨h1, h2⟩ := h
  cases st with
  | recvPacket n =>
    refine ⟨fun hv => ?_, h2⟩
    have := h1 hv
    dsimp only
    omega
  | sendUnvalidated n hUnval hCap =>
    refine ⟨fun _ => hCap, fun hv => ?_⟩
    dsimp only at hv
    rw [hUnval] at hv
    cases hv
  | recvPathResponse tok n hMatch =>
    refine ⟨fun hv => ?_, fun _ => rfl⟩
    dsimp only at hv
    cases hv
  | sendValidated n hVal =>
    refine ⟨fun hv => ?_, h2⟩
    dsimp only at hv
    rw [hVal] at hv
    cases hv

theorem reach_P : ∀ s1 s3, PathReach s1 s3 → P s1 → P s3 := by
  intro s1 s3 h
  induction h with
  | refl => exact id
  | step st _ ih => intro hp; exact ih (step_P _ _ st hp)

theorem solution : Autoprize.Statement := by
  intro tok s h
  exact reach_P _ s h ⟨fun _ => by simp [initPath], fun hv => by simp [initPath] at hv⟩

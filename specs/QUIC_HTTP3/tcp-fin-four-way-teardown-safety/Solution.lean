-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1199)

import Spec
open Autoprize

def P (s : CloseState) : Prop :=
  (s.phase = .finWait2 → s.localFinAcked = true) ∧ (s.phase = .closing → s.peerFinRecvd = true) ∧
  ((s.phase = .timeWait ∨ s.phase = .closed) → s.localFinAcked = true ∧ s.peerFinRecvd = true)

theorem step_P (s s' : CloseState) (st : CloseStep s s') (h : P s) : P s' := by
  obtain ⟨h1, h2, h3⟩ := h
  rcases s with ⟨ph, lfa, pfr⟩
  dsimp only at h1 h2 h3
  cases st <;> (rename_i hp; dsimp only at hp; subst hp) <;> unfold P <;> dsimp only <;> simp_all

theorem reach_P : ∀ s1 s3, CloseReach s1 s3 → P s1 → P s3 := by
  intro s1 s3 h
  induction h with
  | refl => exact id
  | step st _ ih => intro hp; exact ih (step_P _ _ st hp)

theorem closed_fix : ∀ s1 s2, CloseReach s1 s2 → s1.phase = .closed → s2 = s1 := by
  intro s1 s2 h
  induction h with
  | refl => intro _; rfl
  | step st r ih =>
    intro hc
    cases st <;> (rename_i hp; rw [hc] at hp; cases hp)

theorem solution : Autoprize.Statement := by
  refine ⟨?_, fun s1 s2 hc h => closed_fix s1 s2 h hc⟩
  intro s h hp
  have := reach_P _ s h ⟨fun h => by simp at h, fun h => by simp at h, fun h => by simp at h⟩
  exact this.2.2 hp

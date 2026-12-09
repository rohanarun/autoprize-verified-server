-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1203)

import Spec
open Autoprize

def P (s : WgReplay) : Prop :=
  noDupNat s.accepted ∧ (s.hasAny = true → ∀ c, c ∈ s.accepted → c ≤ s.lastCounter) ∧
  (s.hasAny = false → s.accepted = [])

theorem step_P (s s' : WgReplay) (st : WgReplayStep s s') (h : P s) : P s' := by
  obtain ⟨n1, n2, n3⟩ := h
  cases st with
  | acceptFirst c hf =>
    unfold P
    dsimp only
    refine ⟨⟨by simp, trivial⟩, fun _ x hx => ?_, fun h' => by simp at h'⟩
    simp at hx
    omega
  | acceptNewer c hHas hNew =>
    unfold P
    dsimp only
    have hall := n2 hHas
    refine ⟨⟨fun hm => by have := hall c hm; omega, n1⟩, fun _ x hx => ?_, fun h' => by rw [hHas] at h'; cases h'⟩
    rcases List.mem_cons.mp hx with rfl | hx
    · exact Nat.le_refl _
    · have := hall x hx; omega
  | acceptInWindow c hHas hLe hWin hFresh =>
    unfold P
    dsimp only
    refine ⟨⟨hFresh, n1⟩, fun _ x hx => ?_, fun h' => by rw [hHas] at h'; cases h'⟩
    rcases List.mem_cons.mp hx with rfl | hx
    · exact hLe
    · exact n2 hHas x hx

theorem reach_P : ∀ s1 s3, WgReplayReach s1 s3 → P s1 → P s3 := by
  intro s1 s3 h
  induction h with
  | refl => exact id
  | step st _ ih => intro hp; exact ih (step_P _ _ st hp)

theorem solution : Autoprize.Statement := by
  intro w s hw h
  have := reach_P _ s h ⟨trivial, fun h => by simp at h, fun _ => rfl⟩
  exact ⟨this.1, this.2.1⟩

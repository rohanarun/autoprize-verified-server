-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1171)

import Spec
open Autoprize

theorem nm (a b : Nat) : Nat.min a b = min a b := rfl

theorem step_some (b : Nat) (ca : IntermCA) (b' : Nat) (h : stepBudget b ca = some b') :
    b' + (if ca.selfIssued then 0 else 1) ≤ b := by
  rcases ca with ⟨si, pl⟩
  cases si with
  | true =>
    cases pl with
    | none => simp [stepBudget] at h; simp; omega
    | some k => simp [stepBudget, nm] at h; simp; omega
  | false =>
    by_cases hb : b = 0
    · simp [stepBudget, hb] at h
    · cases pl with
      | none => simp [stepBudget, hb] at h; simp; omega
      | some k => simp [stepBudget, hb, nm] at h; simp; omega

theorem step_mono (b1 b2 : Nat) (ca : IntermCA) (b1' : Nat) (hle : b1 ≤ b2) (h : stepBudget b1 ca = some b1') :
    ∃ b2', stepBudget b2 ca = some b2' ∧ b1' ≤ b2' := by
  rcases ca with ⟨si, pl⟩
  cases si with
  | true =>
    cases pl with
    | none => simp [stepBudget] at h ⊢; omega
    | some k => simp [stepBudget, nm] at h ⊢; omega
  | false =>
    by_cases hb : b1 = 0
    · simp [stepBudget, hb] at h
    · have hb2 : b2 ≠ 0 := by omega
      cases pl with
      | none => simp [stepBudget, hb] at h; simp [stepBudget, hb2]; omega
      | some k => simp [stepBudget, hb, nm] at h; simp [stepBudget, hb2, nm]; omega

theorem part1 : ∀ (cas : List IntermCA) (b rem : Nat), validateInterms b cas = some rem →
    nonSelfIssuedCount cas + rem ≤ b := by
  intro cas
  induction cas with
  | nil => intro b rem h; simp [validateInterms] at h; simp [nonSelfIssuedCount]; omega
  | cons ca rest ih =>
    intro b rem h
    simp only [validateInterms] at h
    cases hs : stepBudget b ca with
    | none => rw [hs] at h; simp at h
    | some b' =>
      rw [hs] at h
      have h1 := ih b' rem h
      have h2 := step_some b ca b' hs
      simp only [nonSelfIssuedCount]
      omega

theorem part2 : ∀ (cas : List IntermCA) (b1 b2 r1 : Nat), b1 ≤ b2 → validateInterms b1 cas = some r1 →
    ∃ r2, validateInterms b2 cas = some r2 ∧ r1 ≤ r2 := by
  intro cas
  induction cas with
  | nil => intro b1 b2 r1 hle h; simp [validateInterms] at h; exact ⟨b2, rfl, by omega⟩
  | cons ca rest ih =>
    intro b1 b2 r1 hle h
    simp only [validateInterms] at h ⊢
    cases hs : stepBudget b1 ca with
    | none => rw [hs] at h; simp at h
    | some b1' =>
      rw [hs] at h
      obtain ⟨b2', hs2, hle'⟩ := step_mono b1 b2 ca b1' hle hs
      rw [hs2]
      exact ih b1' b2' r1 hle' h

theorem solution : Autoprize.Statement :=
  ⟨fun b cas rem h => part1 cas b rem h, fun b1 b2 cas r1 hle h => part2 cas b1 b2 r1 hle h⟩

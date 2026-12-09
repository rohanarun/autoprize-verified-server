-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1144)

import Spec
open Autoprize

theorem inv (ic is : Nat) : ∀ s, Reachable ic is s →
    s.totalSent + s.connWin = ic ∧ ∀ sid, s.sentBy sid + s.streamWin sid = is := by
  intro s h
  induction h with
  | base => exact ⟨by simp, fun _ => by simp⟩
  | step _ st ih =>
    obtain ⟨h1, h2⟩ := ih
    cases st with
    | sendData sid n hc hs =>
      refine ⟨by dsimp only; omega, fun x => ?_⟩
      dsimp only [upd]
      by_cases hx : x = sid
      · subst hx
        rw [if_pos rfl, if_pos rfl]
        have := h2 x
        omega
      · rw [if_neg hx, if_neg hx]
        exact h2 x

theorem solution : Autoprize.Statement := by
  intro ic is s h
  obtain ⟨h1, h2⟩ := inv ic is s h
  refine ⟨h1, h2, ?_⟩
  intro s' sid other st hne
  cases st with
  | sendData sid0 n _ _ =>
    dsimp only [upd]
    by_cases h0 : other = sid0
    · subst h0
      right
      rw [if_neg (Ne.symm hne)]
    · left
      rw [if_neg h0]

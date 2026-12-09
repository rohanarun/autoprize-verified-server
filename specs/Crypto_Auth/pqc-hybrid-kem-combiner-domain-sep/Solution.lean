-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #453)

import Spec

private theorem list_eq_of_len_eq_append :
    ∀ {α : Type} (a1 a2 b1 b2 : List α),
      a1.length = a2.length →
      a1 ++ b1 = a2 ++ b2 →
      a1 = a2 ∧ b1 = b2
  | _, [], [], _, _, _, h => ⟨rfl, h⟩
  | _, _ :: _, [], _, _, hlen, _ => by simp at hlen
  | _, [], _ :: _, _, _, hlen, _ => by simp at hlen
  | _, x :: xs, y :: ys, b1, b2, hlen, h => by
    simp only [List.length_cons, Nat.succ.injEq] at hlen
    simp only [List.cons_append, List.cons.injEq] at h
    rcases h with ⟨hxy, htail⟩
    rcases list_eq_of_len_eq_append xs ys b1 b2 hlen htail with ⟨hxs, hbs⟩
    exact ⟨by subst hxy; subst hxs; rfl, hbs⟩

theorem solution : Autoprize.Statement := by
  intro a1 b1 a2 b2 h
  unfold Autoprize.framePair at h
  simp only [List.cons_append, List.cons.injEq] at h
  rcases h with ⟨hlen, hrest⟩
  rcases list_eq_of_len_eq_append a1 a2 (b1.length :: b1) (b2.length :: b2) hlen hrest with ⟨ha, hb⟩
  simp only [List.cons.injEq] at hb
  exact ⟨ha, hb.2⟩

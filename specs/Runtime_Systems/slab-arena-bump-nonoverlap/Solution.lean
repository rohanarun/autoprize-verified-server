-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1198)

import Spec
open Autoprize

theorem inv (cap : Nat) : ∀ s1 s, ArenaReach s1 s → s1 = ⟨cap, 0, []⟩ →
    s.cap = cap ∧ s.offset ≤ cap ∧ (∀ b, b ∈ s.blocks → b.base + b.size ≤ s.offset) ∧
    PairwiseDisjoint s.blocks := by
  intro s1 s h
  induction h with
  | refl => intro e; subst e; simp [PairwiseDisjoint]
  | step _ st ih =>
    intro e
    obtain ⟨h0, h1, h2, h3⟩ := ih e
    cases st with
    | alloc sz hPos hFit =>
      dsimp only
      refine ⟨h0, by omega, ?_, ?_⟩
      · intro b hb
        rcases List.mem_cons.mp hb with rfl | hb
        · dsimp only; omega
        · have := h2 b hb; omega
      · exact ⟨fun c hc => Or.inr (h2 c hc), h3⟩

theorem solution : Autoprize.Statement := by
  intro cap s h
  have ⟨_, a, b, c⟩ := inv cap _ s h rfl
  exact ⟨a, b, c⟩

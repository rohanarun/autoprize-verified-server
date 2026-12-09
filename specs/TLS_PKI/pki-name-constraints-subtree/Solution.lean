-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1170)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_⟩
  · intro ncs1 ncs2 nc e d he hp
    cases h : satisfiesChainNC (ncs1 ++ nc :: ncs2) d with
    | false => rfl
    | true =>
      exfalso
      unfold satisfiesChainNC at h
      have := List.all_eq_true.mp h nc (by simp)
      simp only [satisfiesNC, Bool.and_eq_true] at this
      have hany : (nc.excluded.any fun e => isListPrefix e d) = true := List.any_eq_true.mpr ⟨e, he, hp⟩
      rw [hany] at this
      exact absurd this.2 (by decide)
  · intro ncs nc d h
    simp only [satisfiesChainNC, List.all_cons, Bool.and_eq_true] at h ⊢
    exact h.2

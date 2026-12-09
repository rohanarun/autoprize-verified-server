-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1157)

import Spec
open Autoprize

def P (minP maxP : Nat) (t : NatTable) : Prop :=
  t.maxPort = maxP ∧ minP ≤ t.nextPort ∧ t.nextPort ≤ maxP + 1 ∧ uniqueExtPorts t.entries ∧
  ∀ e, e ∈ t.entries → minP ≤ e.extPort ∧ e.extPort < t.nextPort

theorem step_P (minP maxP : Nat) (t t' : NatTable) (st : NatStep t t') (h : P minP maxP t) : P minP maxP t' := by
  obtain ⟨h0, h1, h2, h3, h4⟩ := h
  cases st with
  | alloc srcIp srcPort hRoom =>
    refine ⟨h0, by dsimp only; omega, by dsimp only; omega, ⟨?_, h3⟩, ?_⟩
    · intro e' he'
      have := h4 e' he'
      dsimp only
      omega
    · intro e he
      rcases List.mem_cons.mp he with rfl | he
      · dsimp only; omega
      · have := h4 e he; dsimp only; omega

theorem reach_P (minP maxP : Nat) : ∀ t1 t3, NatReach t1 t3 → P minP maxP t1 → P minP maxP t3 := by
  intro t1 t3 h
  induction h with
  | refl => exact id
  | step st _ ih => intro hp; exact ih (step_P minP maxP _ _ st hp)

theorem solution : Autoprize.Statement := by
  intro minP maxP t hmp h
  have ⟨_, _, h2, h3, h4⟩ := reach_P minP maxP _ t h
    ⟨rfl, Nat.le_refl _, by dsimp only; omega, trivial, fun e he => by simp at he⟩
  exact ⟨h3, h2, h4⟩

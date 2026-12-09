-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1035)

import Spec

namespace Autoprize

theorem step_seen (s : BillingGw) (k c : Nat) (h : s.seenKeys.contains k = true) :
    stepGw s (k, c) = s := by
  dsimp only [stepGw]
  rw [if_pos h]

def Inv (initBal : Nat) (s : BillingGw) : Prop :=
  s.balance + s.billed = initBal ∧ ∀ k ∈ s.seenKeys, ∀ c, stepGw s (k, c) = s

theorem step_inv (initBal : Nat) (s : BillingGw) (req : Nat × Nat) (h : Inv initBal s) :
    Inv initBal (stepGw s req) := by
  obtain ⟨hsum, hseen⟩ := h
  by_cases hk : s.seenKeys.contains req.1 = true
  · rw [step_seen s req.1 req.2 hk]
    exact ⟨hsum, hseen⟩
  · dsimp only [stepGw]
    rw [if_neg hk]
    by_cases hc : req.2 ≤ s.balance
    · rw [if_pos hc]
      dsimp only [Inv]
      refine ⟨?_, ?_⟩
      · show (s.balance - req.2) + (s.billed + req.2) = initBal
        omega
      · intro k hk' c'
        exact step_seen _ k c' (List.contains_iff_mem.mpr hk')
    · rw [if_neg hc]
      exact ⟨hsum, hseen⟩

theorem run_inv : ∀ (reqs : List (Nat × Nat)) (initBal : Nat) (s : BillingGw),
    Inv initBal s → Inv initBal (reqs.foldl stepGw s)
  | [], initBal, s, h => h
  | r :: rs, initBal, s, h => run_inv rs initBal (stepGw s r) (step_inv initBal s r h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro initBal reqs
  dsimp only [Autoprize.runGw]
  have h := Autoprize.run_inv reqs initBal { balance := initBal, billed := 0, seenKeys := [] }
    (by
      refine ⟨?_, ?_⟩
      · dsimp only; omega
      · intro k hk; simp at hk)
  exact ⟨h.1, fun k c hk => h.2 k hk c⟩

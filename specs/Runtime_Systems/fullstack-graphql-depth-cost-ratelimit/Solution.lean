-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1068)

import Spec

namespace Autoprize

def GqlInv (maxDepth budget : Nat) (s : GqlState) : Prop :=
  s.maxDepth = maxDepth ∧ s.remBudget + s.spentCost = budget ∧
  s.spentCost ≤ budget ∧ s.peakDepth ≤ maxDepth

theorem gql_step (maxDepth budget : Nat) (s : GqlState) (q : GqlQuery)
    (h : GqlInv maxDepth budget s) : GqlInv maxDepth budget (stepGql s q) := by
  obtain ⟨hmax, hsum, hspent, hpeak⟩ := h
  dsimp only [stepGql]
  by_cases hc : (decide (q.depth ≤ s.maxDepth) && decide (q.cost ≤ s.remBudget)) = true
  · rw [if_pos hc]
    rw [Bool.and_eq_true] at hc
    obtain ⟨hd, hcost⟩ := hc
    have hd' : q.depth ≤ s.maxDepth := of_decide_eq_true hd
    have hcost' : q.cost ≤ s.remBudget := of_decide_eq_true hcost
    refine ⟨?_, ?_, ?_, ?_⟩
    · show s.maxDepth = maxDepth
      exact hmax
    · show s.remBudget - q.cost + (s.spentCost + q.cost) = budget
      omega
    · show s.spentCost + q.cost ≤ budget
      omega
    · show Nat.max s.peakDepth q.depth ≤ maxDepth
      have hd'' : q.depth ≤ maxDepth := by
        rw [← hmax]
        exact hd'
      exact Nat.max_le.mpr ⟨hpeak, hd''⟩
  · rw [if_neg hc]
    exact ⟨hmax, hsum, hspent, hpeak⟩

theorem gql_fold (maxDepth budget : Nat) : ∀ (qs : List GqlQuery) (s : GqlState),
    GqlInv maxDepth budget s → GqlInv maxDepth budget (qs.foldl stepGql s)
  | [], s, h => h
  | q :: qs, s, h => by
      simp only [List.foldl]
      exact gql_fold maxDepth budget qs (stepGql s q) (gql_step maxDepth budget s q h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro maxDepth budget qs
  dsimp only
  obtain ⟨-, hsum, hspent, hpeak⟩ := Autoprize.gql_fold maxDepth budget qs
    { maxDepth := maxDepth, remBudget := budget, spentCost := 0, peakDepth := 0 }
    ⟨rfl, by simp, by simp, by simp⟩
  exact ⟨hsum, hspent, hpeak⟩

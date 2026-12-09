-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1093)

import Spec

namespace Autoprize

theorem getCache_put_other (tA tB pA pB v : Nat) (c : List CacheEntry) (h : tA ≠ tB) :
    getCache tB pB (putCache tA pA v c) = getCache tB pB c := by
  show getCache tB pB ({ tenantId := tA, pathId := pA, val := v } :: c) = getCache tB pB c
  have hcond : (decide (tA = tB) && decide (pA = pB)) = false := by
    have h1 : decide (tA = tB) = false := by simp [h]
    rw [h1]
    rfl
  simp only [getCache]
  rw [if_neg (by
    intro hc
    rw [hcond] at hc
    exact Bool.false_ne_true hc)]

end Autoprize

theorem solution : Autoprize.Statement := by
  intro tA tB pA pB v c hne
  exact Autoprize.getCache_put_other tA tB pA pB v c hne

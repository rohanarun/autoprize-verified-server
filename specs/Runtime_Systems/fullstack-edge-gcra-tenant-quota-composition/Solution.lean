-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1045)

import Spec

namespace Autoprize

theorem step_inv (T tau cap : Nat) (s : EdgeTenantState) (now tat0 : Nat)
    (h1 : s.used ≤ cap) (h2 : tat0 + s.used * T ≤ s.tat) :
    (stepEdgeTenant T tau cap s now).used ≤ cap ∧
    tat0 + (stepEdgeTenant T tau cap s now).used * T ≤ (stepEdgeTenant T tau cap s now).tat := by
  by_cases hc : s.tat ≤ now + tau ∧ s.used < cap
  · have hcond : (decide (s.tat ≤ now + tau) && decide (s.used < cap)) = true := by
      simp [hc.1, hc.2]
    simp only [stepEdgeTenant]
    rw [if_pos hcond]
    refine ⟨by simp only; omega, ?_⟩
    simp only [Nat.succ_mul]
    have hmax : s.tat ≤ Nat.max now s.tat := Nat.le_max_right now s.tat
    omega
  · have hcond : ¬ ((decide (s.tat ≤ now + tau) && decide (s.used < cap)) = true) := by
      intro hh
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hh
      exact hc ⟨hh.1, hh.2⟩
    simp only [stepEdgeTenant]
    rw [if_neg hcond]
    exact ⟨h1, h2⟩

theorem run_inv (T tau cap tat0 : Nat) : ∀ (ts : List Nat) (s : EdgeTenantState),
    s.used ≤ cap → tat0 + s.used * T ≤ s.tat →
    (ts.foldl (stepEdgeTenant T tau cap) s).used ≤ cap ∧
    tat0 + (ts.foldl (stepEdgeTenant T tau cap) s).used * T ≤
      (ts.foldl (stepEdgeTenant T tau cap) s).tat
  | [], s, h1, h2 => ⟨h1, h2⟩
  | t :: ts, s, h1, h2 => by
      have hstep := step_inv T tau cap s t tat0 h1 h2
      exact run_inv T tau cap tat0 ts (stepEdgeTenant T tau cap s t) hstep.1 hstep.2

end Autoprize

theorem solution : Autoprize.Statement := by
  intro T tau cap tat0 ts
  have h := Autoprize.run_inv T tau cap tat0 ts { tat := tat0, used := 0 }
    (Nat.zero_le cap) (by simp)
  simpa [Autoprize.runEdgeTenant] using h

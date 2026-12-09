-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1112)

import Spec

namespace Autoprize

theorem gcra_fold_inv (T tau tat0 : Nat) :
    ∀ (l : List Nat) (s : GcraRun),
      tat0 + s.admitted * T ≤ s.tat →
      tat0 + (l.foldl (stepGcraCount T tau) s).admitted * T ≤
        (l.foldl (stepGcraCount T tau) s).tat := by
  intro l
  induction l with
  | nil => intro s h; exact h
  | cons t ts ih =>
      intro s h
      apply ih
      dsimp only [stepGcraCount]
      split
      · rename_i hc
        show tat0 + (s.admitted + 1) * T ≤ Nat.max t s.tat + T
        have hmul : tat0 + (s.admitted + 1) * T = (tat0 + s.admitted * T) + T := by
          rw [Nat.add_mul, Nat.one_mul, Nat.add_assoc]
        rw [hmul]
        have h3 : (tat0 + s.admitted * T) + T ≤ s.tat + T := Nat.add_le_add_right h T
        have h4 : s.tat + T ≤ Nat.max t s.tat + T :=
          Nat.add_le_add_right (Nat.le_max_right t s.tat) T
        exact Nat.le_trans h3 h4
      · exact h

end Autoprize

theorem solution : Autoprize.Statement := by
  intro T tau tat0 ts
  dsimp only [Autoprize.runGcraCount]
  exact Autoprize.gcra_fold_inv T tau tat0 ts { tat := tat0, admitted := 0 }
    (by simp only [Nat.zero_mul, Nat.add_zero]; exact Nat.le_refl tat0)

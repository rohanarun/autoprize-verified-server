-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #169)

import Spec

private theorem waitPath_rank_lt
    (rank : Nat → Nat)
    (waitsFor : Nat → Nat → Prop)
    (h_order : ∀ a b, waitsFor a b → rank a < rank b)
    {a b : Nat}
    (h_path : Autoprize.WaitPath waitsFor a b) :
    rank a < rank b := by
  induction h_path with
  | one h => exact h_order _ _ h
  | step h _ ih => exact Nat.lt_trans (h_order _ _ h) ih

theorem solution : Autoprize.Statement := by
  intro rank waitsFor h_order lock h_cycle
  exact Nat.lt_irrefl (rank lock) (waitPath_rank_lt rank waitsFor h_order h_cycle)

#print axioms solution

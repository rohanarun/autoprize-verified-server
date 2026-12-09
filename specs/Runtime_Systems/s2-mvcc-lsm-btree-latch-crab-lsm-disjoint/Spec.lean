namespace Autoprize

def PBtreeLatchCrab4InFile (lo hi k : Nat) : Prop := lo ≤ k ∧ k ≤ hi

def Statement : Prop :=
  ∀ lo1 hi1 lo2 hi2 k : Nat, hi1 < lo2 →
    PBtreeLatchCrab4InFile lo1 hi1 k → ¬ PBtreeLatchCrab4InFile lo2 hi2 k

end Autoprize

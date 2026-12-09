namespace Autoprize

def PLsmLevelDisjoint4InFile (lo hi k : Nat) : Prop := lo ≤ k ∧ k ≤ hi

def Statement : Prop :=
  ∀ lo1 hi1 lo2 hi2 k : Nat, hi1 < lo2 →
    PLsmLevelDisjoint4InFile lo1 hi1 k → ¬ PLsmLevelDisjoint4InFile lo2 hi2 k

end Autoprize

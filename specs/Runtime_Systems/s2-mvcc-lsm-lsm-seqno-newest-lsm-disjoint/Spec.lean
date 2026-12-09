namespace Autoprize

def PLsmSeqnoNewest4InFile (lo hi k : Nat) : Prop := lo ≤ k ∧ k ≤ hi

def Statement : Prop :=
  ∀ lo1 hi1 lo2 hi2 k : Nat, hi1 < lo2 →
    PLsmSeqnoNewest4InFile lo1 hi1 k → ¬ PLsmSeqnoNewest4InFile lo2 hi2 k

end Autoprize

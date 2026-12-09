namespace Autoprize

def PHealthLiveBudget3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PHealthLiveBudget3ApplyRec (PHealthLiveBudget3ApplyRec cur recLsn) recLsn = PHealthLiveBudget3ApplyRec cur recLsn

end Autoprize

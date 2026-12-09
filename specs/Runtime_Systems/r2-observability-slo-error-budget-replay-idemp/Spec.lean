namespace Autoprize

def PSloErrorBudget3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PSloErrorBudget3ApplyRec (PSloErrorBudget3ApplyRec cur recLsn) recLsn = PSloErrorBudget3ApplyRec cur recLsn

end Autoprize

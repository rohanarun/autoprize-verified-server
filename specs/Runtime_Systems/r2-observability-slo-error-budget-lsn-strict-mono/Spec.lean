namespace Autoprize

def PSloErrorBudget0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PSloErrorBudget0Append lsn r1 ∧
    PSloErrorBudget0Append lsn r1 < PSloErrorBudget0Append (PSloErrorBudget0Append lsn r1) r2

end Autoprize

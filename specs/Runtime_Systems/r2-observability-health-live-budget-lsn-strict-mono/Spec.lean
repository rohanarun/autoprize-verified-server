namespace Autoprize

def PHealthLiveBudget0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PHealthLiveBudget0Append lsn r1 ∧
    PHealthLiveBudget0Append lsn r1 < PHealthLiveBudget0Append (PHealthLiveBudget0Append lsn r1) r2

end Autoprize

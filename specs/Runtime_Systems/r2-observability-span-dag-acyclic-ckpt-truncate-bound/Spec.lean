namespace Autoprize

def PSpanDagAcyclic2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PSpanDagAcyclic2SafeTrunc r s ≤ r ∧ PSpanDagAcyclic2SafeTrunc r s ≤ s

end Autoprize

namespace Autoprize

def PTailSampleDeterm2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PTailSampleDeterm2SafeTrunc r s ≤ r ∧ PTailSampleDeterm2SafeTrunc r s ≤ s

end Autoprize

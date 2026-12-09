namespace Autoprize

def PSpanTimestampOrd2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PSpanTimestampOrd2SafeTrunc r s ≤ r ∧ PSpanTimestampOrd2SafeTrunc r s ≤ s

end Autoprize

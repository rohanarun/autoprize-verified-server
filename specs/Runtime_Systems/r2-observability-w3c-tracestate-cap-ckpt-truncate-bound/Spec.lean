namespace Autoprize

def PW3cTracestateCap2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PW3cTracestateCap2SafeTrunc r s ≤ r ∧ PW3cTracestateCap2SafeTrunc r s ≤ s

end Autoprize

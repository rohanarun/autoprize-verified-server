namespace Autoprize

def PEbpfProfSample2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PEbpfProfSample2SafeTrunc r s ≤ r ∧ PEbpfProfSample2SafeTrunc r s ≤ s

end Autoprize

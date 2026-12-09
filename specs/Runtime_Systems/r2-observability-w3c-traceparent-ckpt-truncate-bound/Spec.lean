namespace Autoprize

def PW3cTraceparent2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PW3cTraceparent2SafeTrunc r s ≤ r ∧ PW3cTraceparent2SafeTrunc r s ≤ s

end Autoprize

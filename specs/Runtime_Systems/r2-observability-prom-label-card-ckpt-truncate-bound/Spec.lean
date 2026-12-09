namespace Autoprize

def PPromLabelCard2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PPromLabelCard2SafeTrunc r s ≤ r ∧ PPromLabelCard2SafeTrunc r s ≤ s

end Autoprize

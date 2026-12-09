namespace Autoprize

def PWalSegmentRot2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalSegmentRot2SafeTrunc r s ≤ r ∧ PWalSegmentRot2SafeTrunc r s ≤ s

end Autoprize

namespace Autoprize

def PWalReplSlotPin2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalReplSlotPin2SafeTrunc r s ≤ r ∧ PWalReplSlotPin2SafeTrunc r s ≤ s

end Autoprize

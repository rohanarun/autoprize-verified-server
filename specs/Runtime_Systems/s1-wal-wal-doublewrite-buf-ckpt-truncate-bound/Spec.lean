namespace Autoprize

def PWalDoublewriteBuf2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalDoublewriteBuf2SafeTrunc r s ≤ r ∧ PWalDoublewriteBuf2SafeTrunc r s ≤ s

end Autoprize

namespace Autoprize

def PWalCrc32cFrame2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalCrc32cFrame2SafeTrunc r s ≤ r ∧ PWalCrc32cFrame2SafeTrunc r s ≤ s

end Autoprize

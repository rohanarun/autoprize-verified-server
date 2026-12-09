namespace Autoprize

def PWalDirectIoAln2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalDirectIoAln2SafeTrunc r s ≤ r ∧ PWalDirectIoAln2SafeTrunc r s ≤ s

end Autoprize

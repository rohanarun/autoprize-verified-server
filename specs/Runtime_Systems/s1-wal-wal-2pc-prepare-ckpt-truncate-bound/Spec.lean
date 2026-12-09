namespace Autoprize

def PWal2pcPrepare2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWal2pcPrepare2SafeTrunc r s ≤ r ∧ PWal2pcPrepare2SafeTrunc r s ≤ s

end Autoprize

namespace Autoprize

def PWalRingTailWrap2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalRingTailWrap2SafeTrunc r s ≤ r ∧ PWalRingTailWrap2SafeTrunc r s ≤ s

end Autoprize

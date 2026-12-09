namespace Autoprize

def PWalGroupCommit2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalGroupCommit2SafeTrunc r s ≤ r ∧ PWalGroupCommit2SafeTrunc r s ≤ s

end Autoprize

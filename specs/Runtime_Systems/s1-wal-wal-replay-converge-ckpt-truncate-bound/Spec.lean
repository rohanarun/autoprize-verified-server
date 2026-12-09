namespace Autoprize

def PWalReplayConverge2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PWalReplayConverge2SafeTrunc r s ≤ r ∧ PWalReplayConverge2SafeTrunc r s ≤ s

end Autoprize

namespace Autoprize

def PConfigGenMono2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PConfigGenMono2SafeTrunc r s ≤ r ∧ PConfigGenMono2SafeTrunc r s ≤ s

end Autoprize

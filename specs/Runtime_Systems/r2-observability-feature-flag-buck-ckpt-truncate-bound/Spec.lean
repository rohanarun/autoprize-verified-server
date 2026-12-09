namespace Autoprize

def PFeatureFlagBuck2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PFeatureFlagBuck2SafeTrunc r s ≤ r ∧ PFeatureFlagBuck2SafeTrunc r s ≤ s

end Autoprize

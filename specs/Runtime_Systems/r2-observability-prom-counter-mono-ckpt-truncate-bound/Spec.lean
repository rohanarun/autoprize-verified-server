namespace Autoprize

def PPromCounterMono2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PPromCounterMono2SafeTrunc r s ≤ r ∧ PPromCounterMono2SafeTrunc r s ≤ s

end Autoprize

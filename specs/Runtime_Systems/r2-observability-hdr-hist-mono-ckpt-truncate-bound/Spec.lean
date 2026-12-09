namespace Autoprize

def PHdrHistMono2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PHdrHistMono2SafeTrunc r s ≤ r ∧ PHdrHistMono2SafeTrunc r s ≤ s

end Autoprize

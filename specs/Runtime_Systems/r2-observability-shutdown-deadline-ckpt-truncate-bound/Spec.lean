namespace Autoprize

def PShutdownDeadline2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PShutdownDeadline2SafeTrunc r s ≤ r ∧ PShutdownDeadline2SafeTrunc r s ≤ s

end Autoprize

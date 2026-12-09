namespace Autoprize

def PShutdownInflight2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PShutdownInflight2SafeTrunc r s ≤ r ∧ PShutdownInflight2SafeTrunc r s ≤ s

end Autoprize

namespace Autoprize

def PPiiRedactScrub2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PPiiRedactScrub2SafeTrunc r s ≤ r ∧ PPiiRedactScrub2SafeTrunc r s ≤ s

end Autoprize

namespace Autoprize

def PAlertDedupWin2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PAlertDedupWin2SafeTrunc r s ≤ r ∧ PAlertDedupWin2SafeTrunc r s ≤ s

end Autoprize

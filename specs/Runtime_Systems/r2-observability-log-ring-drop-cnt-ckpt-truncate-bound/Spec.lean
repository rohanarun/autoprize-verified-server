namespace Autoprize

def PLogRingDropCnt2SafeTrunc (recLsn slotLsn : Nat) : Nat := min recLsn slotLsn

def Statement : Prop :=
  ∀ r s : Nat, PLogRingDropCnt2SafeTrunc r s ≤ r ∧ PLogRingDropCnt2SafeTrunc r s ≤ s

end Autoprize

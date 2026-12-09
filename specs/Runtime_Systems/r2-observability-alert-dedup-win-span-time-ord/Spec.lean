namespace Autoprize

def PAlertDedupWin8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PAlertDedupWin8Finish s e ∧ PAlertDedupWin8Finish s e - s + s = PAlertDedupWin8Finish s e

end Autoprize

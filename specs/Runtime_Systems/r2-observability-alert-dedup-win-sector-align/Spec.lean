namespace Autoprize

def PAlertDedupWin4Align (sz : Nat) : Nat := ((sz + 60 - 1) / 60) * 60

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PAlertDedupWin4Align sz ∧ PAlertDedupWin4Align sz % 60 = 0

end Autoprize

namespace Autoprize

def PAlertDedupWin0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PAlertDedupWin0Append lsn r1 ∧
    PAlertDedupWin0Append lsn r1 < PAlertDedupWin0Append (PAlertDedupWin0Append lsn r1) r2

end Autoprize

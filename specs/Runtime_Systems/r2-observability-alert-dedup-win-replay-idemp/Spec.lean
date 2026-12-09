namespace Autoprize

def PAlertDedupWin3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PAlertDedupWin3ApplyRec (PAlertDedupWin3ApplyRec cur recLsn) recLsn = PAlertDedupWin3ApplyRec cur recLsn

end Autoprize

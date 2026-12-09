namespace Autoprize

def PLogRingDropCnt3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PLogRingDropCnt3ApplyRec (PLogRingDropCnt3ApplyRec cur recLsn) recLsn = PLogRingDropCnt3ApplyRec cur recLsn

end Autoprize

namespace Autoprize

def PSpanTimestampOrd3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PSpanTimestampOrd3ApplyRec (PSpanTimestampOrd3ApplyRec cur recLsn) recLsn = PSpanTimestampOrd3ApplyRec cur recLsn

end Autoprize

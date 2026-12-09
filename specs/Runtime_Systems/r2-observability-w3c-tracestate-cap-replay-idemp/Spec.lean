namespace Autoprize

def PW3cTracestateCap3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PW3cTracestateCap3ApplyRec (PW3cTracestateCap3ApplyRec cur recLsn) recLsn = PW3cTracestateCap3ApplyRec cur recLsn

end Autoprize

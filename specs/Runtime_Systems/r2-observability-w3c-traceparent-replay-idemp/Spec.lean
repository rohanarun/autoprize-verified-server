namespace Autoprize

def PW3cTraceparent3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PW3cTraceparent3ApplyRec (PW3cTraceparent3ApplyRec cur recLsn) recLsn = PW3cTraceparent3ApplyRec cur recLsn

end Autoprize

namespace Autoprize

def PWal2pcPrepare3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWal2pcPrepare3ApplyRec (PWal2pcPrepare3ApplyRec cur recLsn) recLsn = PWal2pcPrepare3ApplyRec cur recLsn

end Autoprize

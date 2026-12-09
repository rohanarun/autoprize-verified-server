namespace Autoprize

def PWalTruncateSafe3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalTruncateSafe3ApplyRec (PWalTruncateSafe3ApplyRec cur recLsn) recLsn = PWalTruncateSafe3ApplyRec cur recLsn

end Autoprize

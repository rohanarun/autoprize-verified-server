namespace Autoprize

def PWalGroupCommit3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalGroupCommit3ApplyRec (PWalGroupCommit3ApplyRec cur recLsn) recLsn = PWalGroupCommit3ApplyRec cur recLsn

end Autoprize

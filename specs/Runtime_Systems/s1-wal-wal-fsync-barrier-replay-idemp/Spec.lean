namespace Autoprize

def PWalFsyncBarrier3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalFsyncBarrier3ApplyRec (PWalFsyncBarrier3ApplyRec cur recLsn) recLsn = PWalFsyncBarrier3ApplyRec cur recLsn

end Autoprize

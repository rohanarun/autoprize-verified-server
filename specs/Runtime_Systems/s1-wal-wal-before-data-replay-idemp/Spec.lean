namespace Autoprize

def PWalBeforeData3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalBeforeData3ApplyRec (PWalBeforeData3ApplyRec cur recLsn) recLsn = PWalBeforeData3ApplyRec cur recLsn

end Autoprize

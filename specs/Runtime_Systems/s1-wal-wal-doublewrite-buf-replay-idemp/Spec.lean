namespace Autoprize

def PWalDoublewriteBuf3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalDoublewriteBuf3ApplyRec (PWalDoublewriteBuf3ApplyRec cur recLsn) recLsn = PWalDoublewriteBuf3ApplyRec cur recLsn

end Autoprize

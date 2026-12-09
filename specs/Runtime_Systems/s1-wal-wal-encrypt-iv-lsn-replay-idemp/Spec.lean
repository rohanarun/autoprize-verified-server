namespace Autoprize

def PWalEncryptIvLsn3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalEncryptIvLsn3ApplyRec (PWalEncryptIvLsn3ApplyRec cur recLsn) recLsn = PWalEncryptIvLsn3ApplyRec cur recLsn

end Autoprize

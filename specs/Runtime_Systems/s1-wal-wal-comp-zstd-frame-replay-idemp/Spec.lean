namespace Autoprize

def PWalCompZstdFrame3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalCompZstdFrame3ApplyRec (PWalCompZstdFrame3ApplyRec cur recLsn) recLsn = PWalCompZstdFrame3ApplyRec cur recLsn

end Autoprize

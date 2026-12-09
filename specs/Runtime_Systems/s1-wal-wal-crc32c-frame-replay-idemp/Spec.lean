namespace Autoprize

def PWalCrc32cFrame3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalCrc32cFrame3ApplyRec (PWalCrc32cFrame3ApplyRec cur recLsn) recLsn = PWalCrc32cFrame3ApplyRec cur recLsn

end Autoprize

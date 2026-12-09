namespace Autoprize

def PWalAriesRedo3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalAriesRedo3ApplyRec (PWalAriesRedo3ApplyRec cur recLsn) recLsn = PWalAriesRedo3ApplyRec cur recLsn

end Autoprize

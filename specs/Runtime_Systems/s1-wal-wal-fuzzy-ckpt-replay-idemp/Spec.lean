namespace Autoprize

def PWalFuzzyCkpt3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalFuzzyCkpt3ApplyRec (PWalFuzzyCkpt3ApplyRec cur recLsn) recLsn = PWalFuzzyCkpt3ApplyRec cur recLsn

end Autoprize

namespace Autoprize

def PWalAriesUndo3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalAriesUndo3ApplyRec (PWalAriesUndo3ApplyRec cur recLsn) recLsn = PWalAriesUndo3ApplyRec cur recLsn

end Autoprize

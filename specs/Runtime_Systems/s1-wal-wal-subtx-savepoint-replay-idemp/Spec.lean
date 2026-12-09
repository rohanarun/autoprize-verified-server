namespace Autoprize

def PWalSubtxSavepoint3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalSubtxSavepoint3ApplyRec (PWalSubtxSavepoint3ApplyRec cur recLsn) recLsn = PWalSubtxSavepoint3ApplyRec cur recLsn

end Autoprize

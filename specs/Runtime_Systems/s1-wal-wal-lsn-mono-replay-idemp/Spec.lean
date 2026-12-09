namespace Autoprize

def PWalLsnMono3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalLsnMono3ApplyRec (PWalLsnMono3ApplyRec cur recLsn) recLsn = PWalLsnMono3ApplyRec cur recLsn

end Autoprize

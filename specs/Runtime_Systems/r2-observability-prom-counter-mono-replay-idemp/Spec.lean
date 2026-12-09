namespace Autoprize

def PPromCounterMono3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PPromCounterMono3ApplyRec (PPromCounterMono3ApplyRec cur recLsn) recLsn = PPromCounterMono3ApplyRec cur recLsn

end Autoprize

namespace Autoprize

def PHealthReadyLatch3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PHealthReadyLatch3ApplyRec (PHealthReadyLatch3ApplyRec cur recLsn) recLsn = PHealthReadyLatch3ApplyRec cur recLsn

end Autoprize

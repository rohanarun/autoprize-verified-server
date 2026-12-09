namespace Autoprize

def PWalRingTailWrap3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalRingTailWrap3ApplyRec (PWalRingTailWrap3ApplyRec cur recLsn) recLsn = PWalRingTailWrap3ApplyRec cur recLsn

end Autoprize

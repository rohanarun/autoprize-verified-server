namespace Autoprize

def PWalSegmentRot3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalSegmentRot3ApplyRec (PWalSegmentRot3ApplyRec cur recLsn) recLsn = PWalSegmentRot3ApplyRec cur recLsn

end Autoprize

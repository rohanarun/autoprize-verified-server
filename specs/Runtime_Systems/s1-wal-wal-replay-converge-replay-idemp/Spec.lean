namespace Autoprize

def PWalReplayConverge3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PWalReplayConverge3ApplyRec (PWalReplayConverge3ApplyRec cur recLsn) recLsn = PWalReplayConverge3ApplyRec cur recLsn

end Autoprize

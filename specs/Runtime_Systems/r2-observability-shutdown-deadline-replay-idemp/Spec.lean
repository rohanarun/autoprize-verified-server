namespace Autoprize

def PShutdownDeadline3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PShutdownDeadline3ApplyRec (PShutdownDeadline3ApplyRec cur recLsn) recLsn = PShutdownDeadline3ApplyRec cur recLsn

end Autoprize

namespace Autoprize

def PShutdownInflight3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PShutdownInflight3ApplyRec (PShutdownInflight3ApplyRec cur recLsn) recLsn = PShutdownInflight3ApplyRec cur recLsn

end Autoprize

namespace Autoprize

def PConfigGenMono3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PConfigGenMono3ApplyRec (PConfigGenMono3ApplyRec cur recLsn) recLsn = PConfigGenMono3ApplyRec cur recLsn

end Autoprize

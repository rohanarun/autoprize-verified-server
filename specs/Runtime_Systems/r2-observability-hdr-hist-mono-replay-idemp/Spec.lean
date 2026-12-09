namespace Autoprize

def PHdrHistMono3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PHdrHistMono3ApplyRec (PHdrHistMono3ApplyRec cur recLsn) recLsn = PHdrHistMono3ApplyRec cur recLsn

end Autoprize

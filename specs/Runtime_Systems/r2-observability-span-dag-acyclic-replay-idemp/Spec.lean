namespace Autoprize

def PSpanDagAcyclic3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PSpanDagAcyclic3ApplyRec (PSpanDagAcyclic3ApplyRec cur recLsn) recLsn = PSpanDagAcyclic3ApplyRec cur recLsn

end Autoprize

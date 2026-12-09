namespace Autoprize

def PSpanDagAcyclic0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PSpanDagAcyclic0Append lsn r1 ∧
    PSpanDagAcyclic0Append lsn r1 < PSpanDagAcyclic0Append (PSpanDagAcyclic0Append lsn r1) r2

end Autoprize

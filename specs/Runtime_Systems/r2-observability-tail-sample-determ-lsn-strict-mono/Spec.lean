namespace Autoprize

def PTailSampleDeterm0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PTailSampleDeterm0Append lsn r1 ∧
    PTailSampleDeterm0Append lsn r1 < PTailSampleDeterm0Append (PTailSampleDeterm0Append lsn r1) r2

end Autoprize

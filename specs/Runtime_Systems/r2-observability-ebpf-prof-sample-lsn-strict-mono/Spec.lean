namespace Autoprize

def PEbpfProfSample0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PEbpfProfSample0Append lsn r1 ∧
    PEbpfProfSample0Append lsn r1 < PEbpfProfSample0Append (PEbpfProfSample0Append lsn r1) r2

end Autoprize

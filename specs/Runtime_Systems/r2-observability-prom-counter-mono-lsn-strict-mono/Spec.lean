namespace Autoprize

def PPromCounterMono0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PPromCounterMono0Append lsn r1 ∧
    PPromCounterMono0Append lsn r1 < PPromCounterMono0Append (PPromCounterMono0Append lsn r1) r2

end Autoprize

namespace Autoprize

def PConfigGenMono0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PConfigGenMono0Append lsn r1 ∧
    PConfigGenMono0Append lsn r1 < PConfigGenMono0Append (PConfigGenMono0Append lsn r1) r2

end Autoprize

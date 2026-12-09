namespace Autoprize

def PAuditHashChain0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PAuditHashChain0Append lsn r1 ∧
    PAuditHashChain0Append lsn r1 < PAuditHashChain0Append (PAuditHashChain0Append lsn r1) r2

end Autoprize

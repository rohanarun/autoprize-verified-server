namespace Autoprize

def PWalSubtxSavepoint0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalSubtxSavepoint0Append lsn r1 ∧
    PWalSubtxSavepoint0Append lsn r1 < PWalSubtxSavepoint0Append (PWalSubtxSavepoint0Append lsn r1) r2

end Autoprize

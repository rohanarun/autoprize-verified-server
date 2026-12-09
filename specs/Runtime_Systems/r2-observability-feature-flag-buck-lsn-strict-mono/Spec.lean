namespace Autoprize

def PFeatureFlagBuck0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PFeatureFlagBuck0Append lsn r1 ∧
    PFeatureFlagBuck0Append lsn r1 < PFeatureFlagBuck0Append (PFeatureFlagBuck0Append lsn r1) r2

end Autoprize

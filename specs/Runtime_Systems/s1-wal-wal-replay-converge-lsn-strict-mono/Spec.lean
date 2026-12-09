namespace Autoprize

def PWalReplayConverge0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PWalReplayConverge0Append lsn r1 ∧
    PWalReplayConverge0Append lsn r1 < PWalReplayConverge0Append (PWalReplayConverge0Append lsn r1) r2

end Autoprize

namespace Autoprize

def PWalFsyncBarrier4Align (sz : Nat) : Nat := ((sz + 4 - 1) / 4) * 4

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalFsyncBarrier4Align sz ∧ PWalFsyncBarrier4Align sz % 4 = 0

end Autoprize

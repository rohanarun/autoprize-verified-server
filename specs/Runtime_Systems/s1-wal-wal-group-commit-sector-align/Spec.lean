namespace Autoprize

def PWalGroupCommit4Align (sz : Nat) : Nat := ((sz + 16 - 1) / 16) * 16

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalGroupCommit4Align sz ∧ PWalGroupCommit4Align sz % 16 = 0

end Autoprize

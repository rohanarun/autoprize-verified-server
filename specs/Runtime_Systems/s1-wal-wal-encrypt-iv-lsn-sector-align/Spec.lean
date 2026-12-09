namespace Autoprize

def PWalEncryptIvLsn4Align (sz : Nat) : Nat := ((sz + 16 - 1) / 16) * 16

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalEncryptIvLsn4Align sz ∧ PWalEncryptIvLsn4Align sz % 16 = 0

end Autoprize

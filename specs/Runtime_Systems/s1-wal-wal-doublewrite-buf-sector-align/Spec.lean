namespace Autoprize

def PWalDoublewriteBuf4Align (sz : Nat) : Nat := ((sz + 4096 - 1) / 4096) * 4096

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalDoublewriteBuf4Align sz ∧ PWalDoublewriteBuf4Align sz % 4096 = 0

end Autoprize

namespace Autoprize

def PWalNvmeAtomic4Align (sz : Nat) : Nat := ((sz + 512 - 1) / 512) * 512

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalNvmeAtomic4Align sz ∧ PWalNvmeAtomic4Align sz % 512 = 0

end Autoprize

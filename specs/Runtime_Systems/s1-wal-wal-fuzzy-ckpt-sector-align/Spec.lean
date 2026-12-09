namespace Autoprize

def PWalFuzzyCkpt4Align (sz : Nat) : Nat := ((sz + 32 - 1) / 32) * 32

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalFuzzyCkpt4Align sz ∧ PWalFuzzyCkpt4Align sz % 32 = 0

end Autoprize

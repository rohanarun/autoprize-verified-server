namespace Autoprize

def PConfigGenMono4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PConfigGenMono4Align sz ∧ PConfigGenMono4Align sz % 1 = 0

end Autoprize

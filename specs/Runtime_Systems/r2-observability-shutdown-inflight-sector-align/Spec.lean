namespace Autoprize

def PShutdownInflight4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PShutdownInflight4Align sz ∧ PShutdownInflight4Align sz % 1 = 0

end Autoprize

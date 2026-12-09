namespace Autoprize

def PTcpFinClose0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 120 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 120 < h → PTcpFinClose0InWindow h s = false

end Autoprize

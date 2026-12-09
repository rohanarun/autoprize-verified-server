namespace Autoprize

def PTcpWscaleShift0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 14 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 14 < h → PTcpWscaleShift0InWindow h s = false

end Autoprize

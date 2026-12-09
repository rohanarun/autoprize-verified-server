namespace Autoprize

def PDtls13NatRebinding0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 64 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 64 < h → PDtls13NatRebinding0InWindow h s = false

end Autoprize

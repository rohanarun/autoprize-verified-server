namespace Autoprize

def PDtls13CidRouting0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 64 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 64 < h → PDtls13CidRouting0InWindow h s = false

end Autoprize

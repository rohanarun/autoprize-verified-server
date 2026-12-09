namespace Autoprize

def PDtls13RtoBackoff0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 60 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 60 < h → PDtls13RtoBackoff0InWindow h s = false

end Autoprize

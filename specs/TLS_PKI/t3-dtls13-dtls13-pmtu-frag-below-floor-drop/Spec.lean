namespace Autoprize

def PDtls13PmtuFrag0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 1200 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 1200 < h → PDtls13PmtuFrag0InWindow h s = false

end Autoprize

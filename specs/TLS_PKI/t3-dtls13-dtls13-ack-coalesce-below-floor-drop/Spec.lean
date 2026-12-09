namespace Autoprize

def PDtls13AckCoalesce0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 128 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 128 < h → PDtls13AckCoalesce0InWindow h s = false

end Autoprize

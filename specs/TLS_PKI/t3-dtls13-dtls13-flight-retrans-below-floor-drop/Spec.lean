namespace Autoprize

def PDtls13FlightRetrans0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 32 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 32 < h → PDtls13FlightRetrans0InWindow h s = false

end Autoprize

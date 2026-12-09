namespace Autoprize

def PDtls13AntiAmp0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 3 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 3 < h → PDtls13AntiAmp0InWindow h s = false

end Autoprize

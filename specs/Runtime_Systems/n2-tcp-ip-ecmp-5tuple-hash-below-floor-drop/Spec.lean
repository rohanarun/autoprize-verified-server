namespace Autoprize

def PEcmp5tupleHash0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 64 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 64 < h → PEcmp5tupleHash0InWindow h s = false

end Autoprize

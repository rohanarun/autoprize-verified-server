namespace Autoprize

def PDtls13SeqnoReconstruct0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 256 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 256 < h → PDtls13SeqnoReconstruct0InWindow h s = false

end Autoprize

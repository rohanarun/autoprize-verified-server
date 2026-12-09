namespace Autoprize

def PIp4IhlBounds0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 60 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 60 < h → PIp4IhlBounds0InWindow h s = false

end Autoprize

namespace Autoprize

def PIp4FragOverlap0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 1500 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 1500 < h → PIp4FragOverlap0InWindow h s = false

end Autoprize

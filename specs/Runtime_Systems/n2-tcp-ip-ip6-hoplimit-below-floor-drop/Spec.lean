namespace Autoprize

def PIp6Hoplimit0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 255 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 255 < h → PIp6Hoplimit0InWindow h s = false

end Autoprize

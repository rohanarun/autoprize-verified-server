namespace Autoprize

def PIp4TtlDec0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 255 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 255 < h → PIp4TtlDec0InWindow h s = false

end Autoprize

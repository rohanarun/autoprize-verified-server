namespace Autoprize

def PCidrLpmDeterm0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 32 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 32 < h → PCidrLpmDeterm0InWindow h s = false

end Autoprize

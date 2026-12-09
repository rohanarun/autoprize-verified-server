namespace Autoprize

def PDtls13DupFragDrop0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 64 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 64 < h → PDtls13DupFragDrop0InWindow h s = false

end Autoprize

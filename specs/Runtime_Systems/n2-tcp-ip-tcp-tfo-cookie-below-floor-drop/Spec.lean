namespace Autoprize

def PTcpTfoCookie0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 64 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 64 < h → PTcpTfoCookie0InWindow h s = false

end Autoprize

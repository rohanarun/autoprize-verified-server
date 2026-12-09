namespace Autoprize

def PTcpMssClamp0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 1460 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 1460 < h → PTcpMssClamp0InWindow h s = false

end Autoprize

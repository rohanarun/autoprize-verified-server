namespace Autoprize

def PNatPortAlloc0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 16384 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 16384 < h → PNatPortAlloc0InWindow h s = false

end Autoprize

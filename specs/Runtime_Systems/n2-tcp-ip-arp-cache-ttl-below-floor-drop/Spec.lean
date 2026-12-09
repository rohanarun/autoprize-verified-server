namespace Autoprize

def PArpCacheTtl0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 300 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 300 < h → PArpCacheTtl0InWindow h s = false

end Autoprize

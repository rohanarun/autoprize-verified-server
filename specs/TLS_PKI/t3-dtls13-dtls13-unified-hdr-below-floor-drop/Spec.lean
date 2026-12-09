namespace Autoprize

def PDtls13UnifiedHdr0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 128 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 128 < h → PDtls13UnifiedHdr0InWindow h s = false

end Autoprize

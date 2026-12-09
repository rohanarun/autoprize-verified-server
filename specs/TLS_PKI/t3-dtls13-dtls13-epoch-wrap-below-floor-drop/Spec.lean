namespace Autoprize

def PDtls13EpochWrap0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 65535 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 65535 < h → PDtls13EpochWrap0InWindow h s = false

end Autoprize

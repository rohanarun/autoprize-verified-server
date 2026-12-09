namespace Autoprize

def PDtls13Replay1280InWindow (highest seq : Nat) : Bool :=
  decide (seq + 128 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 128 < h → PDtls13Replay1280InWindow h s = false

end Autoprize

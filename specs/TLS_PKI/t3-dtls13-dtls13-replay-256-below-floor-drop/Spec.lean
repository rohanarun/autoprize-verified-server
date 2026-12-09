namespace Autoprize

def PDtls13Replay2560InWindow (highest seq : Nat) : Bool :=
  decide (seq + 256 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 256 < h → PDtls13Replay2560InWindow h s = false

end Autoprize

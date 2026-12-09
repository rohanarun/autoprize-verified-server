namespace Autoprize

def PDtls13Replay640InWindow (highest seq : Nat) : Bool :=
  decide (seq + 64 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 64 < h → PDtls13Replay640InWindow h s = false

end Autoprize

namespace Autoprize

def PIcmpRateLimit0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 100 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 100 < h → PIcmpRateLimit0InWindow h s = false

end Autoprize

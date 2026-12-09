namespace Autoprize

def PEd448Goldilocks3LowS (s order : Nat) : Nat :=
  if 2 * s ≤ order then s else order - s

def Statement : Prop :=
  ∀ s order : Nat, s ≤ order → 2 * PEd448Goldilocks3LowS s order ≤ order

end Autoprize

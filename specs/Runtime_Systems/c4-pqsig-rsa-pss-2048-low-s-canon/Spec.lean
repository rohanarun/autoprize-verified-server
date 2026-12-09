namespace Autoprize

def PRsaPss20483LowS (s order : Nat) : Nat :=
  if 2 * s ≤ order then s else order - s

def Statement : Prop :=
  ∀ s order : Nat, s ≤ order → 2 * PRsaPss20483LowS s order ≤ order

end Autoprize

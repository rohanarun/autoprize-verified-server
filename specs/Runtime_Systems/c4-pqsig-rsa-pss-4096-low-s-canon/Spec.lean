namespace Autoprize

def PRsaPss40963LowS (s order : Nat) : Nat :=
  if 2 * s ≤ order then s else order - s

def Statement : Prop :=
  ∀ s order : Nat, s ≤ order → 2 * PRsaPss40963LowS s order ≤ order

end Autoprize

namespace Autoprize

def PSlhDsa256s3LowS (s order : Nat) : Nat :=
  if 2 * s ≤ order then s else order - s

def Statement : Prop :=
  ∀ s order : Nat, s ≤ order → 2 * PSlhDsa256s3LowS s order ≤ order

end Autoprize

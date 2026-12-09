namespace Autoprize

def PHqc2565Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PHqc2565Compress x d < 2 ^ d

end Autoprize

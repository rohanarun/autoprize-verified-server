namespace Autoprize

def PKyberFoTransform5Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PKyberFoTransform5Compress x d < 2 ^ d

end Autoprize

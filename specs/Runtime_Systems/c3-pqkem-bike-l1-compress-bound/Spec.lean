namespace Autoprize

def PBikeL15Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PBikeL15Compress x d < 2 ^ d

end Autoprize

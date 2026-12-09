namespace Autoprize

def PFrodokem9765Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PFrodokem9765Compress x d < 2 ^ d

end Autoprize

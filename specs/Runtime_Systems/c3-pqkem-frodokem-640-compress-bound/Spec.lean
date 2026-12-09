namespace Autoprize

def PFrodokem6405Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PFrodokem6405Compress x d < 2 ^ d

end Autoprize

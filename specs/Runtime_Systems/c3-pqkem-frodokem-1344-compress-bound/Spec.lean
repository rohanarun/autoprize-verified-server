namespace Autoprize

def PFrodokem13445Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PFrodokem13445Compress x d < 2 ^ d

end Autoprize

namespace Autoprize

def PMlKem5125Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PMlKem5125Compress x d < 2 ^ d

end Autoprize

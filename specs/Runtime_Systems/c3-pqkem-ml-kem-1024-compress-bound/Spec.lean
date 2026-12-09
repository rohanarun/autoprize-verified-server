namespace Autoprize

def PMlKem10245Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PMlKem10245Compress x d < 2 ^ d

end Autoprize

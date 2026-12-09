namespace Autoprize

def PMlKem7685Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PMlKem7685Compress x d < 2 ^ d

end Autoprize

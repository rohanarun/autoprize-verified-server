namespace Autoprize

def PNtruHrss7015Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PNtruHrss7015Compress x d < 2 ^ d

end Autoprize

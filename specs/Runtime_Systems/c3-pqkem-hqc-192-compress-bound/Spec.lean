namespace Autoprize

def PHqc1925Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PHqc1925Compress x d < 2 ^ d

end Autoprize

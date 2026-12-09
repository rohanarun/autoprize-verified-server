namespace Autoprize

def PNtruHps20485095Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PNtruHps20485095Compress x d < 2 ^ d

end Autoprize

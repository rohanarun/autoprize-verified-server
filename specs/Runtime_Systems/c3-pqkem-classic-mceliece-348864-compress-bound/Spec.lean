namespace Autoprize

def PClassicMceliece3488645Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PClassicMceliece3488645Compress x d < 2 ^ d

end Autoprize

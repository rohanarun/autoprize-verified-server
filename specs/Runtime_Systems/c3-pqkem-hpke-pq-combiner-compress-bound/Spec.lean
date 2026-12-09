namespace Autoprize

def PHpkePqCombiner5Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PHpkePqCombiner5Compress x d < 2 ^ d

end Autoprize

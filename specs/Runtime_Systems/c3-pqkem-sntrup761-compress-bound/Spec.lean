namespace Autoprize

def PSntrup7615Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PSntrup7615Compress x d < 2 ^ d

end Autoprize

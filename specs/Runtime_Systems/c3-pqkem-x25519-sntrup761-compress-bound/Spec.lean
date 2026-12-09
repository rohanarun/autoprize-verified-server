namespace Autoprize

def PX25519Sntrup7615Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PX25519Sntrup7615Compress x d < 2 ^ d

end Autoprize

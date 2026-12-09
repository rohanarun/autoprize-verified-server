namespace Autoprize

def PX25519Mlkem7685Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PX25519Mlkem7685Compress x d < 2 ^ d

end Autoprize

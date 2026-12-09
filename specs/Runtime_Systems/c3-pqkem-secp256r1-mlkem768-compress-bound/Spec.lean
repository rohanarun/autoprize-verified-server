namespace Autoprize

def PSecp256r1Mlkem7685Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PSecp256r1Mlkem7685Compress x d < 2 ^ d

end Autoprize

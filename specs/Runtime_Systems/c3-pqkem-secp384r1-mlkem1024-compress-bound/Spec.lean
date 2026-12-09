namespace Autoprize

def PSecp384r1Mlkem10245Compress (x d : Nat) : Nat := x % (2 ^ d)

def Statement : Prop :=
  ∀ x d : Nat, PSecp384r1Mlkem10245Compress x d < 2 ^ d

end Autoprize

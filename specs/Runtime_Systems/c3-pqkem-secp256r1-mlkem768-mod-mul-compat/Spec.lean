namespace Autoprize

def PSecp256r1Mlkem7682MulMod (a b : Nat) : Nat := (a * b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PSecp256r1Mlkem7682MulMod (a % 3329) (b % 3329) = PSecp256r1Mlkem7682MulMod a b

end Autoprize

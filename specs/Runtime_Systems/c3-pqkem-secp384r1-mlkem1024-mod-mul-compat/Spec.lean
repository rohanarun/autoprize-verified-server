namespace Autoprize

def PSecp384r1Mlkem10242MulMod (a b : Nat) : Nat := (a * b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PSecp384r1Mlkem10242MulMod (a % 3329) (b % 3329) = PSecp384r1Mlkem10242MulMod a b

end Autoprize

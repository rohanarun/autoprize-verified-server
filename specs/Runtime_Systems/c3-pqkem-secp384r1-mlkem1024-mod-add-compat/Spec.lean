namespace Autoprize

def PSecp384r1Mlkem10241AddMod (a b : Nat) : Nat := (a + b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PSecp384r1Mlkem10241AddMod (a % 3329) (b % 3329) = PSecp384r1Mlkem10241AddMod a b

end Autoprize

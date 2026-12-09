namespace Autoprize

def PSecp256r1Mlkem7681AddMod (a b : Nat) : Nat := (a + b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PSecp256r1Mlkem7681AddMod (a % 3329) (b % 3329) = PSecp256r1Mlkem7681AddMod a b

end Autoprize

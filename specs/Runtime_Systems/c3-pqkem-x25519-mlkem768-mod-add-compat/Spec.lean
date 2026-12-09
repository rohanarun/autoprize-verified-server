namespace Autoprize

def PX25519Mlkem7681AddMod (a b : Nat) : Nat := (a + b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PX25519Mlkem7681AddMod (a % 3329) (b % 3329) = PX25519Mlkem7681AddMod a b

end Autoprize

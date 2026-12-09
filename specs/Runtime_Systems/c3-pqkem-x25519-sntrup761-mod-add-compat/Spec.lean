namespace Autoprize

def PX25519Sntrup7611AddMod (a b : Nat) : Nat := (a + b) % 4591

def Statement : Prop :=
  ∀ a b : Nat, PX25519Sntrup7611AddMod (a % 4591) (b % 4591) = PX25519Sntrup7611AddMod a b

end Autoprize

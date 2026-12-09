namespace Autoprize

def PX25519Sntrup7612MulMod (a b : Nat) : Nat := (a * b) % 4591

def Statement : Prop :=
  ∀ a b : Nat, PX25519Sntrup7612MulMod (a % 4591) (b % 4591) = PX25519Sntrup7612MulMod a b

end Autoprize

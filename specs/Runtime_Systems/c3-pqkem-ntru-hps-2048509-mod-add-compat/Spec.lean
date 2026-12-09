namespace Autoprize

def PNtruHps20485091AddMod (a b : Nat) : Nat := (a + b) % 2048

def Statement : Prop :=
  ∀ a b : Nat, PNtruHps20485091AddMod (a % 2048) (b % 2048) = PNtruHps20485091AddMod a b

end Autoprize

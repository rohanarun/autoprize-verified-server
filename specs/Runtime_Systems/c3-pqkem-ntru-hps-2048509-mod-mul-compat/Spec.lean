namespace Autoprize

def PNtruHps20485092MulMod (a b : Nat) : Nat := (a * b) % 2048

def Statement : Prop :=
  ∀ a b : Nat, PNtruHps20485092MulMod (a % 2048) (b % 2048) = PNtruHps20485092MulMod a b

end Autoprize

namespace Autoprize

def PFrodokem13442MulMod (a b : Nat) : Nat := (a * b) % 65536

def Statement : Prop :=
  ∀ a b : Nat, PFrodokem13442MulMod (a % 65536) (b % 65536) = PFrodokem13442MulMod a b

end Autoprize

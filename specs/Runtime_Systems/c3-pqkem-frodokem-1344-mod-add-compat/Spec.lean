namespace Autoprize

def PFrodokem13441AddMod (a b : Nat) : Nat := (a + b) % 65536

def Statement : Prop :=
  ∀ a b : Nat, PFrodokem13441AddMod (a % 65536) (b % 65536) = PFrodokem13441AddMod a b

end Autoprize

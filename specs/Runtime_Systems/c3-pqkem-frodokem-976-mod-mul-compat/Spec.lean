namespace Autoprize

def PFrodokem9762MulMod (a b : Nat) : Nat := (a * b) % 65536

def Statement : Prop :=
  ∀ a b : Nat, PFrodokem9762MulMod (a % 65536) (b % 65536) = PFrodokem9762MulMod a b

end Autoprize

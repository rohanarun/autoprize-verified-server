namespace Autoprize

def PFrodokem9761AddMod (a b : Nat) : Nat := (a + b) % 65536

def Statement : Prop :=
  ∀ a b : Nat, PFrodokem9761AddMod (a % 65536) (b % 65536) = PFrodokem9761AddMod a b

end Autoprize

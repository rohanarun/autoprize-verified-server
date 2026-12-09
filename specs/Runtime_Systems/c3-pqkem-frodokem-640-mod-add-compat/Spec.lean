namespace Autoprize

def PFrodokem6401AddMod (a b : Nat) : Nat := (a + b) % 32768

def Statement : Prop :=
  ∀ a b : Nat, PFrodokem6401AddMod (a % 32768) (b % 32768) = PFrodokem6401AddMod a b

end Autoprize

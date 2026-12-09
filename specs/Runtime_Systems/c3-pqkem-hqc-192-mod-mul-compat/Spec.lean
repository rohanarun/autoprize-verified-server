namespace Autoprize

def PHqc1922MulMod (a b : Nat) : Nat := (a * b) % 257

def Statement : Prop :=
  ∀ a b : Nat, PHqc1922MulMod (a % 257) (b % 257) = PHqc1922MulMod a b

end Autoprize

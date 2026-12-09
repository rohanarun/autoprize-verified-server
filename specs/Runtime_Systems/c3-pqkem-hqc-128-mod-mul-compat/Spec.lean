namespace Autoprize

def PHqc1282MulMod (a b : Nat) : Nat := (a * b) % 257

def Statement : Prop :=
  ∀ a b : Nat, PHqc1282MulMod (a % 257) (b % 257) = PHqc1282MulMod a b

end Autoprize

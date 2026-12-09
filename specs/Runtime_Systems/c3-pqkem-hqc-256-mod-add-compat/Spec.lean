namespace Autoprize

def PHqc2561AddMod (a b : Nat) : Nat := (a + b) % 257

def Statement : Prop :=
  ∀ a b : Nat, PHqc2561AddMod (a % 257) (b % 257) = PHqc2561AddMod a b

end Autoprize

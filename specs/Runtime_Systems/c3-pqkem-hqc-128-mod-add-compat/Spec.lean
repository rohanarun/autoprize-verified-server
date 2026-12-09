namespace Autoprize

def PHqc1281AddMod (a b : Nat) : Nat := (a + b) % 257

def Statement : Prop :=
  ∀ a b : Nat, PHqc1281AddMod (a % 257) (b % 257) = PHqc1281AddMod a b

end Autoprize

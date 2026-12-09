namespace Autoprize

def PHqc1921AddMod (a b : Nat) : Nat := (a + b) % 257

def Statement : Prop :=
  ∀ a b : Nat, PHqc1921AddMod (a % 257) (b % 257) = PHqc1921AddMod a b

end Autoprize

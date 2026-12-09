namespace Autoprize

def PMlKem7681AddMod (a b : Nat) : Nat := (a + b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PMlKem7681AddMod (a % 3329) (b % 3329) = PMlKem7681AddMod a b

end Autoprize

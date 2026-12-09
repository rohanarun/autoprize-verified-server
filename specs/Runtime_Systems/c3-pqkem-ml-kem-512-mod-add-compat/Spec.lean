namespace Autoprize

def PMlKem5121AddMod (a b : Nat) : Nat := (a + b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PMlKem5121AddMod (a % 3329) (b % 3329) = PMlKem5121AddMod a b

end Autoprize

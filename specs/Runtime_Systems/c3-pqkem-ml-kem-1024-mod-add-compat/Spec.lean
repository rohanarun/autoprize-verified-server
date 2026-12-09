namespace Autoprize

def PMlKem10241AddMod (a b : Nat) : Nat := (a + b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PMlKem10241AddMod (a % 3329) (b % 3329) = PMlKem10241AddMod a b

end Autoprize

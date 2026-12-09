namespace Autoprize

def PMlKem10242MulMod (a b : Nat) : Nat := (a * b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PMlKem10242MulMod (a % 3329) (b % 3329) = PMlKem10242MulMod a b

end Autoprize

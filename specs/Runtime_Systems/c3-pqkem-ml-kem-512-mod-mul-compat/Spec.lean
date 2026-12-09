namespace Autoprize

def PMlKem5122MulMod (a b : Nat) : Nat := (a * b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PMlKem5122MulMod (a % 3329) (b % 3329) = PMlKem5122MulMod a b

end Autoprize

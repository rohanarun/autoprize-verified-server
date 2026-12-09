namespace Autoprize

def PMlKem7682MulMod (a b : Nat) : Nat := (a * b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PMlKem7682MulMod (a % 3329) (b % 3329) = PMlKem7682MulMod a b

end Autoprize

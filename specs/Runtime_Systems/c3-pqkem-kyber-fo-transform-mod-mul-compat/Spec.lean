namespace Autoprize

def PKyberFoTransform2MulMod (a b : Nat) : Nat := (a * b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PKyberFoTransform2MulMod (a % 3329) (b % 3329) = PKyberFoTransform2MulMod a b

end Autoprize

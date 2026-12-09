namespace Autoprize

def PKyberFoTransform1AddMod (a b : Nat) : Nat := (a + b) % 3329

def Statement : Prop :=
  ∀ a b : Nat, PKyberFoTransform1AddMod (a % 3329) (b % 3329) = PKyberFoTransform1AddMod a b

end Autoprize

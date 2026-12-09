namespace Autoprize

def PKyberFoTransform0Reduce (x : Nat) : Nat := x % 3329

def Statement : Prop :=
  ∀ x y : Nat, PKyberFoTransform0Reduce (x + y) < 3329 ∧ PKyberFoTransform0Reduce (x * y) < 3329

end Autoprize

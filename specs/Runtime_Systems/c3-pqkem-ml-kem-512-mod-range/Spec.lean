namespace Autoprize

def PMlKem5120Reduce (x : Nat) : Nat := x % 3329

def Statement : Prop :=
  ∀ x y : Nat, PMlKem5120Reduce (x + y) < 3329 ∧ PMlKem5120Reduce (x * y) < 3329

end Autoprize

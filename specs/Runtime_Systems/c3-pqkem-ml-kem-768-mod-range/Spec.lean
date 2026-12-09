namespace Autoprize

def PMlKem7680Reduce (x : Nat) : Nat := x % 3329

def Statement : Prop :=
  ∀ x y : Nat, PMlKem7680Reduce (x + y) < 3329 ∧ PMlKem7680Reduce (x * y) < 3329

end Autoprize

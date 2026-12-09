namespace Autoprize

def PMlKem10240Reduce (x : Nat) : Nat := x % 3329

def Statement : Prop :=
  ∀ x y : Nat, PMlKem10240Reduce (x + y) < 3329 ∧ PMlKem10240Reduce (x * y) < 3329

end Autoprize

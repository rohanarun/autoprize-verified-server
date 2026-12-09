namespace Autoprize

def PHpkePqCombiner0Reduce (x : Nat) : Nat := x % 3329

def Statement : Prop :=
  ∀ x y : Nat, PHpkePqCombiner0Reduce (x + y) < 3329 ∧ PHpkePqCombiner0Reduce (x * y) < 3329

end Autoprize

namespace Autoprize

def PHqc2560Reduce (x : Nat) : Nat := x % 257

def Statement : Prop :=
  ∀ x y : Nat, PHqc2560Reduce (x + y) < 257 ∧ PHqc2560Reduce (x * y) < 257

end Autoprize

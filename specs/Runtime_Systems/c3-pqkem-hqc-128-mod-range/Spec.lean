namespace Autoprize

def PHqc1280Reduce (x : Nat) : Nat := x % 257

def Statement : Prop :=
  ∀ x y : Nat, PHqc1280Reduce (x + y) < 257 ∧ PHqc1280Reduce (x * y) < 257

end Autoprize

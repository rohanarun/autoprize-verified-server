namespace Autoprize

def PHqc1920Reduce (x : Nat) : Nat := x % 257

def Statement : Prop :=
  ∀ x y : Nat, PHqc1920Reduce (x + y) < 257 ∧ PHqc1920Reduce (x * y) < 257

end Autoprize

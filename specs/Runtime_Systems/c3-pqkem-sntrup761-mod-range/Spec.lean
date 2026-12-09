namespace Autoprize

def PSntrup7610Reduce (x : Nat) : Nat := x % 4591

def Statement : Prop :=
  ∀ x y : Nat, PSntrup7610Reduce (x + y) < 4591 ∧ PSntrup7610Reduce (x * y) < 4591

end Autoprize

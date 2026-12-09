namespace Autoprize

def PNtruHrss7010Reduce (x : Nat) : Nat := x % 8192

def Statement : Prop :=
  ∀ x y : Nat, PNtruHrss7010Reduce (x + y) < 8192 ∧ PNtruHrss7010Reduce (x * y) < 8192

end Autoprize

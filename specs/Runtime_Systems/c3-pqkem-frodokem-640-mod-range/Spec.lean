namespace Autoprize

def PFrodokem6400Reduce (x : Nat) : Nat := x % 32768

def Statement : Prop :=
  ∀ x y : Nat, PFrodokem6400Reduce (x + y) < 32768 ∧ PFrodokem6400Reduce (x * y) < 32768

end Autoprize

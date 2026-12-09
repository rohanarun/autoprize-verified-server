namespace Autoprize

def PFrodokem13440Reduce (x : Nat) : Nat := x % 65536

def Statement : Prop :=
  ∀ x y : Nat, PFrodokem13440Reduce (x + y) < 65536 ∧ PFrodokem13440Reduce (x * y) < 65536

end Autoprize

namespace Autoprize

def PDeoxysIi2565Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PDeoxysIi2565Mask iv (PDeoxysIi2565Mask iv seq) = seq

end Autoprize

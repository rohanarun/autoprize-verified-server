namespace Autoprize

def PAegis2565Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PAegis2565Mask iv (PAegis2565Mask iv seq) = seq

end Autoprize

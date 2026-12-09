namespace Autoprize

def PAegis128l5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PAegis128l5Mask iv (PAegis128l5Mask iv seq) = seq

end Autoprize

namespace Autoprize

def PSshChachaAead5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PSshChachaAead5Mask iv (PSshChachaAead5Mask iv seq) = seq

end Autoprize

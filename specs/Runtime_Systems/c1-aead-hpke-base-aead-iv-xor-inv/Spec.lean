namespace Autoprize

def PHpkeBaseAead5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PHpkeBaseAead5Mask iv (PHpkeBaseAead5Mask iv seq) = seq

end Autoprize

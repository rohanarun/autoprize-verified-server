namespace Autoprize

def PAes128Ccm5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PAes128Ccm5Mask iv (PAes128Ccm5Mask iv seq) = seq

end Autoprize

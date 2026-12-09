namespace Autoprize

def PAes128Ccm85Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PAes128Ccm85Mask iv (PAes128Ccm85Mask iv seq) = seq

end Autoprize

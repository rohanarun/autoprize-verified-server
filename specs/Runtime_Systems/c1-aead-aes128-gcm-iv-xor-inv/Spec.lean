namespace Autoprize

def PAes128Gcm5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PAes128Gcm5Mask iv (PAes128Gcm5Mask iv seq) = seq

end Autoprize

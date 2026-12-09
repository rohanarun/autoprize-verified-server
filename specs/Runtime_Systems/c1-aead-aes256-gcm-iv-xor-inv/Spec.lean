namespace Autoprize

def PAes256Gcm5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PAes256Gcm5Mask iv (PAes256Gcm5Mask iv seq) = seq

end Autoprize

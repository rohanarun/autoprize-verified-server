namespace Autoprize

def PAes256GcmSiv5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PAes256GcmSiv5Mask iv (PAes256GcmSiv5Mask iv seq) = seq

end Autoprize

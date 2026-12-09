namespace Autoprize

def POcb3Aes2565Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, POcb3Aes2565Mask iv (POcb3Aes2565Mask iv seq) = seq

end Autoprize

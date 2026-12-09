namespace Autoprize

def PAscon128a5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PAscon128a5Mask iv (PAscon128a5Mask iv seq) = seq

end Autoprize

namespace Autoprize

def PQuic1rttAead5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PQuic1rttAead5Mask iv (PQuic1rttAead5Mask iv seq) = seq

end Autoprize

namespace Autoprize

def PQuicInitialAead5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PQuicInitialAead5Mask iv (PQuicInitialAead5Mask iv seq) = seq

end Autoprize

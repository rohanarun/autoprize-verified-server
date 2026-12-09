namespace Autoprize

def PDtls13EpochAead5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PDtls13EpochAead5Mask iv (PDtls13EpochAead5Mask iv seq) = seq

end Autoprize

namespace Autoprize

def PWgTransportAead5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PWgTransportAead5Mask iv (PWgTransportAead5Mask iv seq) = seq

end Autoprize

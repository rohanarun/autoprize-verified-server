namespace Autoprize

def PKmEnvelopeAead5Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PKmEnvelopeAead5Mask iv (PKmEnvelopeAead5Mask iv seq) = seq

end Autoprize

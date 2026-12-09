namespace Autoprize

def PXchacha20Poly13055Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PXchacha20Poly13055Mask iv (PXchacha20Poly13055Mask iv seq) = seq

end Autoprize

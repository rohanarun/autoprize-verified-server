namespace Autoprize

def PChacha20Poly13055Mask (iv seq : Nat) : Nat := iv ^^^ seq

def Statement : Prop :=
  ∀ iv seq : Nat, PChacha20Poly13055Mask iv (PChacha20Poly13055Mask iv seq) = seq

end Autoprize

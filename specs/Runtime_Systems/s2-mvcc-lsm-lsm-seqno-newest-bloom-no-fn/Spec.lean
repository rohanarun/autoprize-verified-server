namespace Autoprize

def PLsmSeqnoNewest6Insert (bits mask : Nat) : Nat := bits ||| mask
def PLsmSeqnoNewest6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PLsmSeqnoNewest6Query (PLsmSeqnoNewest6Insert bits mask) mask = true

end Autoprize

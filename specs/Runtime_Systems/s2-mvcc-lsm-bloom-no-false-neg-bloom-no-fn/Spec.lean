namespace Autoprize

def PBloomNoFalseNeg6Insert (bits mask : Nat) : Nat := bits ||| mask
def PBloomNoFalseNeg6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PBloomNoFalseNeg6Query (PBloomNoFalseNeg6Insert bits mask) mask = true

end Autoprize

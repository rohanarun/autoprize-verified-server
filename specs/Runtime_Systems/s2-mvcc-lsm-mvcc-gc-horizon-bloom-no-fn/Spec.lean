namespace Autoprize

def PMvccGcHorizon6Insert (bits mask : Nat) : Nat := bits ||| mask
def PMvccGcHorizon6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PMvccGcHorizon6Query (PMvccGcHorizon6Insert bits mask) mask = true

end Autoprize

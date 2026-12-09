namespace Autoprize

def PMvccSsiRwCycle6Insert (bits mask : Nat) : Nat := bits ||| mask
def PMvccSsiRwCycle6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PMvccSsiRwCycle6Query (PMvccSsiRwCycle6Insert bits mask) mask = true

end Autoprize

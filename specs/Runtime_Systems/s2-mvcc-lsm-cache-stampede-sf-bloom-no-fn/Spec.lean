namespace Autoprize

def PCacheStampedeSf6Insert (bits mask : Nat) : Nat := bits ||| mask
def PCacheStampedeSf6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PCacheStampedeSf6Query (PCacheStampedeSf6Insert bits mask) mask = true

end Autoprize

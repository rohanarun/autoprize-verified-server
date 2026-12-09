namespace Autoprize

def PCuckooEvictBound6Insert (bits mask : Nat) : Nat := bits ||| mask
def PCuckooEvictBound6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PCuckooEvictBound6Query (PCuckooEvictBound6Insert bits mask) mask = true

end Autoprize

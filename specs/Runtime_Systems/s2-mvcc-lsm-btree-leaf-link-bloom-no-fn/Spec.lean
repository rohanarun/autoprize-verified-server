namespace Autoprize

def PBtreeLeafLink6Insert (bits mask : Nat) : Nat := bits ||| mask
def PBtreeLeafLink6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PBtreeLeafLink6Query (PBtreeLeafLink6Insert bits mask) mask = true

end Autoprize

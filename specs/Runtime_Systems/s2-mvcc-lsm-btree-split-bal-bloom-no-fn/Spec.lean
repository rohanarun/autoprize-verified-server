namespace Autoprize

def PBtreeSplitBal6Insert (bits mask : Nat) : Nat := bits ||| mask
def PBtreeSplitBal6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PBtreeSplitBal6Query (PBtreeSplitBal6Insert bits mask) mask = true

end Autoprize

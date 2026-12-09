namespace Autoprize

def PBtreeMergeBal6Insert (bits mask : Nat) : Nat := bits ||| mask
def PBtreeMergeBal6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PBtreeMergeBal6Query (PBtreeMergeBal6Insert bits mask) mask = true

end Autoprize

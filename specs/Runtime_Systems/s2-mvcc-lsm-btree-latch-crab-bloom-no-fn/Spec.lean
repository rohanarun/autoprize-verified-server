namespace Autoprize

def PBtreeLatchCrab6Insert (bits mask : Nat) : Nat := bits ||| mask
def PBtreeLatchCrab6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PBtreeLatchCrab6Query (PBtreeLatchCrab6Insert bits mask) mask = true

end Autoprize

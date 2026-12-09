namespace Autoprize

def PBtreeKeyOrder6Insert (bits mask : Nat) : Nat := bits ||| mask
def PBtreeKeyOrder6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PBtreeKeyOrder6Query (PBtreeKeyOrder6Insert bits mask) mask = true

end Autoprize

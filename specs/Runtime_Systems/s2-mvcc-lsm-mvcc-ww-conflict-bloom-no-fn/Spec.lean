namespace Autoprize

def PMvccWwConflict6Insert (bits mask : Nat) : Nat := bits ||| mask
def PMvccWwConflict6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PMvccWwConflict6Query (PMvccWwConflict6Insert bits mask) mask = true

end Autoprize

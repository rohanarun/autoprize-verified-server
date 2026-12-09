namespace Autoprize

def PLsmTombstoneGc6Insert (bits mask : Nat) : Nat := bits ||| mask
def PLsmTombstoneGc6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PLsmTombstoneGc6Query (PLsmTombstoneGc6Insert bits mask) mask = true

end Autoprize

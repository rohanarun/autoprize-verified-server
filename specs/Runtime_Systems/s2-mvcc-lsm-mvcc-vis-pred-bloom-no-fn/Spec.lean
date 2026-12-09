namespace Autoprize

def PMvccVisPred6Insert (bits mask : Nat) : Nat := bits ||| mask
def PMvccVisPred6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PMvccVisPred6Query (PMvccVisPred6Insert bits mask) mask = true

end Autoprize

namespace Autoprize

def PCacheLruCap6Insert (bits mask : Nat) : Nat := bits ||| mask
def PCacheLruCap6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PCacheLruCap6Query (PCacheLruCap6Insert bits mask) mask = true

end Autoprize

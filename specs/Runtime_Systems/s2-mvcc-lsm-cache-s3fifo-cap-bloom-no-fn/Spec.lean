namespace Autoprize

def PCacheS3fifoCap6Insert (bits mask : Nat) : Nat := bits ||| mask
def PCacheS3fifoCap6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PCacheS3fifoCap6Query (PCacheS3fifoCap6Insert bits mask) mask = true

end Autoprize

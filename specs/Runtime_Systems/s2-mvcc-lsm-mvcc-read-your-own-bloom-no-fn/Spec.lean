namespace Autoprize

def PMvccReadYourOwn6Insert (bits mask : Nat) : Nat := bits ||| mask
def PMvccReadYourOwn6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PMvccReadYourOwn6Query (PMvccReadYourOwn6Insert bits mask) mask = true

end Autoprize

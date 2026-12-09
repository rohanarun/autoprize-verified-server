namespace Autoprize

def PLsmMemtableFreeze6Insert (bits mask : Nat) : Nat := bits ||| mask
def PLsmMemtableFreeze6Query (bits mask : Nat) : Bool := decide ((bits &&& mask) = mask)

def Statement : Prop :=
  ∀ bits mask : Nat, PLsmMemtableFreeze6Query (PLsmMemtableFreeze6Insert bits mask) mask = true

end Autoprize

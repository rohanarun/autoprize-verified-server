namespace Autoprize

def EExecDbBtreeLexCmpSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecDbBtreeLexCmpHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecDbBtreeLexCmpHasBits (EExecDbBtreeLexCmpSetBits slot mask) mask = true

end Autoprize

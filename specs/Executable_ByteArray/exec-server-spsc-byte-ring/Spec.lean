namespace Autoprize

def EExecServerSpscByteRingSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecServerSpscByteRingHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecServerSpscByteRingHasBits (EExecServerSpscByteRingSetBits slot mask) mask = true

end Autoprize

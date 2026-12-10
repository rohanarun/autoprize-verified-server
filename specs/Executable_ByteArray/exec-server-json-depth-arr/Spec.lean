namespace Autoprize

def EExecServerJsonDepthArrSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecServerJsonDepthArrHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecServerJsonDepthArrHasBits (EExecServerJsonDepthArrSetBits slot mask) mask = true

end Autoprize

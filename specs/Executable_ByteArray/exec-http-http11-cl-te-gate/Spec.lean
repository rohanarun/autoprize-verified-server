namespace Autoprize

def EExecHttpHttp11ClTeGateSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecHttpHttp11ClTeGateHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecHttpHttp11ClTeGateHasBits (EExecHttpHttp11ClTeGateSetBits slot mask) mask = true

end Autoprize

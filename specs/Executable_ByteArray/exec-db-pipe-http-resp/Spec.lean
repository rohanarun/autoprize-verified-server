namespace Autoprize

def EExecDbPipeHttpRespSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecDbPipeHttpRespHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecDbPipeHttpRespHasBits (EExecDbPipeHttpRespSetBits slot mask) mask = true

end Autoprize

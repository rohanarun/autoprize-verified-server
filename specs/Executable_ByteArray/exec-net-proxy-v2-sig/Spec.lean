namespace Autoprize

def EExecNetProxyV2SigSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecNetProxyV2SigHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecNetProxyV2SigHasBits (EExecNetProxyV2SigSetBits slot mask) mask = true

end Autoprize

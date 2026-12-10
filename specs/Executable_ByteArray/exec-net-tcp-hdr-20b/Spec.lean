namespace Autoprize

def EExecNetTcpHdr20bSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecNetTcpHdr20bHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecNetTcpHdr20bHasBits (EExecNetTcpHdr20bSetBits slot mask) mask = true

end Autoprize

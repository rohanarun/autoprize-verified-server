namespace Autoprize

def EExecTlsTls13ExtTlvSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecTlsTls13ExtTlvHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecTlsTls13ExtTlvHasBits (EExecTlsTls13ExtTlvSetBits slot mask) mask = true

end Autoprize

namespace Autoprize

def EExecHttpH3FrameHdrSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecHttpH3FrameHdrHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecHttpH3FrameHdrHasBits (EExecHttpH3FrameHdrSetBits slot mask) mask = true

end Autoprize

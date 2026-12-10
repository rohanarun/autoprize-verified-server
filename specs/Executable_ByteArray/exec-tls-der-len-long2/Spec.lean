namespace Autoprize

def EExecTlsDerLenLong2SetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecTlsDerLenLong2HasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecTlsDerLenLong2HasBits (EExecTlsDerLenLong2SetBits slot mask) mask = true

end Autoprize

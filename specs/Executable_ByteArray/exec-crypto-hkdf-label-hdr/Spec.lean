namespace Autoprize

def EExecCryptoHkdfLabelHdrSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecCryptoHkdfLabelHdrHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecCryptoHkdfLabelHdrHasBits (EExecCryptoHkdfLabelHdrSetBits slot mask) mask = true

end Autoprize

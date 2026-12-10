namespace Autoprize

def EExecCryptoEd25519SigBytesSetBits (slot mask : UInt8) : UInt8 := slot ||| mask
def EExecCryptoEd25519SigBytesHasBits (slot mask : UInt8) : Bool := (slot &&& mask) == mask

def Statement : Prop :=
  ∀ slot mask : UInt8, EExecCryptoEd25519SigBytesHasBits (EExecCryptoEd25519SigBytesSetBits slot mask) mask = true

end Autoprize

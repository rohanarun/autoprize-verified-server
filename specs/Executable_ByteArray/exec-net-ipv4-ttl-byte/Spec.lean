namespace Autoprize

def EExecNetIpv4TtlByteXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecNetIpv4TtlByteXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecNetIpv4TtlByteXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecNetIpv4TtlByteXorBytes k (EExecNetIpv4TtlByteXorBytes k bs) = bs

end Autoprize

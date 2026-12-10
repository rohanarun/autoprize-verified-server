namespace Autoprize

def EExecNetDnsPtr14bXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecNetDnsPtr14bXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecNetDnsPtr14bXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecNetDnsPtr14bXorBytes k (EExecNetDnsPtr14bXorBytes k bs) = bs

end Autoprize

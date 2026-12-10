namespace Autoprize

def EExecHttpHttp2Settings6bXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecHttpHttp2Settings6bXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecHttpHttp2Settings6bXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecHttpHttp2Settings6bXorBytes k (EExecHttpHttp2Settings6bXorBytes k bs) = bs

end Autoprize

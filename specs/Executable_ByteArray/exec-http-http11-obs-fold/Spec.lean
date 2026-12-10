namespace Autoprize

def EExecHttpHttp11ObsFoldXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecHttpHttp11ObsFoldXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecHttpHttp11ObsFoldXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecHttpHttp11ObsFoldXorBytes k (EExecHttpHttp11ObsFoldXorBytes k bs) = bs

end Autoprize

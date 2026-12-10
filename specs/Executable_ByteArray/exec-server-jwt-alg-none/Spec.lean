namespace Autoprize

def EExecServerJwtAlgNoneXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecServerJwtAlgNoneXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecServerJwtAlgNoneXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecServerJwtAlgNoneXorBytes k (EExecServerJwtAlgNoneXorBytes k bs) = bs

end Autoprize

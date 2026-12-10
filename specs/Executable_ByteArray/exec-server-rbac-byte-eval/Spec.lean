namespace Autoprize

def EExecServerRbacByteEvalXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecServerRbacByteEvalXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecServerRbacByteEvalXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecServerRbacByteEvalXorBytes k (EExecServerRbacByteEvalXorBytes k bs) = bs

end Autoprize

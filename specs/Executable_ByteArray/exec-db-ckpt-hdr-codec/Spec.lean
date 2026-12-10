namespace Autoprize

def EExecDbCkptHdrCodecXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecDbCkptHdrCodecXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecDbCkptHdrCodecXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecDbCkptHdrCodecXorBytes k (EExecDbCkptHdrCodecXorBytes k bs) = bs

end Autoprize

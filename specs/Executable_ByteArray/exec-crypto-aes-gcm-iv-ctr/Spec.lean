namespace Autoprize

def EExecCryptoAesGcmIvCtrXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecCryptoAesGcmIvCtrXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecCryptoAesGcmIvCtrXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecCryptoAesGcmIvCtrXorBytes k (EExecCryptoAesGcmIvCtrXorBytes k bs) = bs

end Autoprize

namespace Autoprize

def EExecCryptoSha256SchedIdxXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecCryptoSha256SchedIdxXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecCryptoSha256SchedIdxXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecCryptoSha256SchedIdxXorBytes k (EExecCryptoSha256SchedIdxXorBytes k bs) = bs

end Autoprize

namespace Autoprize

def EExecTlsTls13InnerCtXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecTlsTls13InnerCtXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecTlsTls13InnerCtXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecTlsTls13InnerCtXorBytes k (EExecTlsTls13InnerCtXorBytes k bs) = bs

end Autoprize

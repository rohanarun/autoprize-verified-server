namespace Autoprize

def EExecTlsTls13KeyupdateWireXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecTlsTls13KeyupdateWireXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecTlsTls13KeyupdateWireXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecTlsTls13KeyupdateWireXorBytes k (EExecTlsTls13KeyupdateWireXorBytes k bs) = bs

end Autoprize

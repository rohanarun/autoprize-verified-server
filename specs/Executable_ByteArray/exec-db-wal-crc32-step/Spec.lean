namespace Autoprize

def EExecDbWalCrc32StepXorByte (k b : UInt8) : UInt8 := k ^^^ b

def EExecDbWalCrc32StepXorBytes (k : UInt8) (bs : List UInt8) : List UInt8 :=
  bs.map (EExecDbWalCrc32StepXorByte k)

def Statement : Prop :=
  ∀ (k : UInt8) (bs : List UInt8),
    EExecDbWalCrc32StepXorBytes k (EExecDbWalCrc32StepXorBytes k bs) = bs

end Autoprize

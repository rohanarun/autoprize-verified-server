namespace Autoprize

def EExecCryptoHmacIpadOpadCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecCryptoHmacIpadOpadCtDiff a b = 0 ↔ a = b

end Autoprize

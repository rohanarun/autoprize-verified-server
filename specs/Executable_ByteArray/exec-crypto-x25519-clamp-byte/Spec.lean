namespace Autoprize

def EExecCryptoX25519ClampByteCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecCryptoX25519ClampByteCtDiff a b = 0 ↔ a = b

end Autoprize

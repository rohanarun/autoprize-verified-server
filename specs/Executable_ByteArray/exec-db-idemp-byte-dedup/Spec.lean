namespace Autoprize

def EExecDbIdempByteDedupCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecDbIdempByteDedupCtDiff a b = 0 ↔ a = b

end Autoprize

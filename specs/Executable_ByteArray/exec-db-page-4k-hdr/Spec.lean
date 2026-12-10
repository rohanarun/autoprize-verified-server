namespace Autoprize

def EExecDbPage4kHdrCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecDbPage4kHdrCtDiff a b = 0 ↔ a = b

end Autoprize

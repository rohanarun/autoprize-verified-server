namespace Autoprize

def EExecServerW3cTraceparentCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecServerW3cTraceparentCtDiff a b = 0 ↔ a = b

end Autoprize

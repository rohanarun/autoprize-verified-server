namespace Autoprize

def EExecServerUtf82bValidCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecServerUtf82bValidCtDiff a b = 0 ↔ a = b

end Autoprize

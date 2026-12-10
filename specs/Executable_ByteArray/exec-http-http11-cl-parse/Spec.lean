namespace Autoprize

def EExecHttpHttp11ClParseCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecHttpHttp11ClParseCtDiff a b = 0 ↔ a = b

end Autoprize

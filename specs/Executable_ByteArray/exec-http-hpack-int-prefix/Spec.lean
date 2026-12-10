namespace Autoprize

def EExecHttpHpackIntPrefixCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecHttpHpackIntPrefixCtDiff a b = 0 ↔ a = b

end Autoprize

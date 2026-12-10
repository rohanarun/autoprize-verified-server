namespace Autoprize

def EExecNetWgHdr16bCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecNetWgHdr16bCtDiff a b = 0 ↔ a = b

end Autoprize

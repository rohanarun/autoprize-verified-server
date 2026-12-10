namespace Autoprize

def EExecTlsTls13BinderSliceCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecTlsTls13BinderSliceCtDiff a b = 0 ↔ a = b

end Autoprize

namespace Autoprize

def EExecNetIpv6Hdr40bCtDiff (a b : UInt8) : UInt8 := a ^^^ b

def Statement : Prop :=
  ∀ a b : UInt8, EExecNetIpv6Hdr40bCtDiff a b = 0 ↔ a = b

end Autoprize

namespace Autoprize

structure PEbpfLoopBound6Sem where
  avail : Nat
  inUse : Nat

def PEbpfLoopBound6Acquire (s : PEbpfLoopBound6Sem) : PEbpfLoopBound6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PEbpfLoopBound6Release (s : PEbpfLoopBound6Sem) : PEbpfLoopBound6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PEbpfLoopBound6Sem,
    (PEbpfLoopBound6Acquire s).avail + (PEbpfLoopBound6Acquire s).inUse = s.avail + s.inUse ∧
    (PEbpfLoopBound6Release s).avail + (PEbpfLoopBound6Release s).inUse = s.avail + s.inUse

end Autoprize

namespace Autoprize

structure PEbpfPktBounds6Sem where
  avail : Nat
  inUse : Nat

def PEbpfPktBounds6Acquire (s : PEbpfPktBounds6Sem) : PEbpfPktBounds6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PEbpfPktBounds6Release (s : PEbpfPktBounds6Sem) : PEbpfPktBounds6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PEbpfPktBounds6Sem,
    (PEbpfPktBounds6Acquire s).avail + (PEbpfPktBounds6Acquire s).inUse = s.avail + s.inUse ∧
    (PEbpfPktBounds6Release s).avail + (PEbpfPktBounds6Release s).inUse = s.avail + s.inUse

end Autoprize

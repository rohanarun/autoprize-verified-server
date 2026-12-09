namespace Autoprize

structure PEbpfStack512b6Sem where
  avail : Nat
  inUse : Nat

def PEbpfStack512b6Acquire (s : PEbpfStack512b6Sem) : PEbpfStack512b6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PEbpfStack512b6Release (s : PEbpfStack512b6Sem) : PEbpfStack512b6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PEbpfStack512b6Sem,
    (PEbpfStack512b6Acquire s).avail + (PEbpfStack512b6Acquire s).inUse = s.avail + s.inUse ∧
    (PEbpfStack512b6Release s).avail + (PEbpfStack512b6Release s).inUse = s.avail + s.inUse

end Autoprize

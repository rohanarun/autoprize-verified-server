namespace Autoprize

structure PEbpfRingbufResv6Sem where
  avail : Nat
  inUse : Nat

def PEbpfRingbufResv6Acquire (s : PEbpfRingbufResv6Sem) : PEbpfRingbufResv6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PEbpfRingbufResv6Release (s : PEbpfRingbufResv6Sem) : PEbpfRingbufResv6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PEbpfRingbufResv6Sem,
    (PEbpfRingbufResv6Acquire s).avail + (PEbpfRingbufResv6Acquire s).inUse = s.avail + s.inUse ∧
    (PEbpfRingbufResv6Release s).avail + (PEbpfRingbufResv6Release s).inUse = s.avail + s.inUse

end Autoprize

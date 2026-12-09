namespace Autoprize

structure PXdpL4DnatCsum6Sem where
  avail : Nat
  inUse : Nat

def PXdpL4DnatCsum6Acquire (s : PXdpL4DnatCsum6Sem) : PXdpL4DnatCsum6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PXdpL4DnatCsum6Release (s : PXdpL4DnatCsum6Sem) : PXdpL4DnatCsum6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PXdpL4DnatCsum6Sem,
    (PXdpL4DnatCsum6Acquire s).avail + (PXdpL4DnatCsum6Acquire s).inUse = s.avail + s.inUse ∧
    (PXdpL4DnatCsum6Release s).avail + (PXdpL4DnatCsum6Release s).inUse = s.avail + s.inUse

end Autoprize

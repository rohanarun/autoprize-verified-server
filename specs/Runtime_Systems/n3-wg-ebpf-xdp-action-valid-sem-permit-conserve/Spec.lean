namespace Autoprize

structure PXdpActionValid6Sem where
  avail : Nat
  inUse : Nat

def PXdpActionValid6Acquire (s : PXdpActionValid6Sem) : PXdpActionValid6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PXdpActionValid6Release (s : PXdpActionValid6Sem) : PXdpActionValid6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PXdpActionValid6Sem,
    (PXdpActionValid6Acquire s).avail + (PXdpActionValid6Acquire s).inUse = s.avail + s.inUse ∧
    (PXdpActionValid6Release s).avail + (PXdpActionValid6Release s).inUse = s.avail + s.inUse

end Autoprize

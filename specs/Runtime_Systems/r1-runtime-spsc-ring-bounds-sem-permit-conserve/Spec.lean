namespace Autoprize

structure PSpscRingBounds6Sem where
  avail : Nat
  inUse : Nat

def PSpscRingBounds6Acquire (s : PSpscRingBounds6Sem) : PSpscRingBounds6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PSpscRingBounds6Release (s : PSpscRingBounds6Sem) : PSpscRingBounds6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PSpscRingBounds6Sem,
    (PSpscRingBounds6Acquire s).avail + (PSpscRingBounds6Acquire s).inUse = s.avail + s.inUse ∧
    (PSpscRingBounds6Release s).avail + (PSpscRingBounds6Release s).inUse = s.avail + s.inUse

end Autoprize

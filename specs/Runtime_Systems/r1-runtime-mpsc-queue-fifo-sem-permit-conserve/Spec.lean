namespace Autoprize

structure PMpscQueueFifo6Sem where
  avail : Nat
  inUse : Nat

def PMpscQueueFifo6Acquire (s : PMpscQueueFifo6Sem) : PMpscQueueFifo6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PMpscQueueFifo6Release (s : PMpscQueueFifo6Sem) : PMpscQueueFifo6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PMpscQueueFifo6Sem,
    (PMpscQueueFifo6Acquire s).avail + (PMpscQueueFifo6Acquire s).inUse = s.avail + s.inUse ∧
    (PMpscQueueFifo6Release s).avail + (PMpscQueueFifo6Release s).inUse = s.avail + s.inUse

end Autoprize

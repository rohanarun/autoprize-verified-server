namespace Autoprize

structure PFutexWaitWake6Sem where
  avail : Nat
  inUse : Nat

def PFutexWaitWake6Acquire (s : PFutexWaitWake6Sem) : PFutexWaitWake6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PFutexWaitWake6Release (s : PFutexWaitWake6Sem) : PFutexWaitWake6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PFutexWaitWake6Sem,
    (PFutexWaitWake6Acquire s).avail + (PFutexWaitWake6Acquire s).inUse = s.avail + s.inUse ∧
    (PFutexWaitWake6Release s).avail + (PFutexWaitWake6Release s).inUse = s.avail + s.inUse

end Autoprize

namespace Autoprize

structure PStackCanaryGuard6Sem where
  avail : Nat
  inUse : Nat

def PStackCanaryGuard6Acquire (s : PStackCanaryGuard6Sem) : PStackCanaryGuard6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PStackCanaryGuard6Release (s : PStackCanaryGuard6Sem) : PStackCanaryGuard6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PStackCanaryGuard6Sem,
    (PStackCanaryGuard6Acquire s).avail + (PStackCanaryGuard6Acquire s).inUse = s.avail + s.inUse ∧
    (PStackCanaryGuard6Release s).avail + (PStackCanaryGuard6Release s).inUse = s.avail + s.inUse

end Autoprize

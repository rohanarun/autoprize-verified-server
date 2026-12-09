namespace Autoprize

structure PStructConcCancel6Sem where
  avail : Nat
  inUse : Nat

def PStructConcCancel6Acquire (s : PStructConcCancel6Sem) : PStructConcCancel6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PStructConcCancel6Release (s : PStructConcCancel6Sem) : PStructConcCancel6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PStructConcCancel6Sem,
    (PStructConcCancel6Acquire s).avail + (PStructConcCancel6Acquire s).inUse = s.avail + s.inUse ∧
    (PStructConcCancel6Release s).avail + (PStructConcCancel6Release s).inUse = s.avail + s.inUse

end Autoprize

namespace Autoprize

structure PFdTableBounds6Sem where
  avail : Nat
  inUse : Nat

def PFdTableBounds6Acquire (s : PFdTableBounds6Sem) : PFdTableBounds6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PFdTableBounds6Release (s : PFdTableBounds6Sem) : PFdTableBounds6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PFdTableBounds6Sem,
    (PFdTableBounds6Acquire s).avail + (PFdTableBounds6Acquire s).inUse = s.avail + s.inUse ∧
    (PFdTableBounds6Release s).avail + (PFdTableBounds6Release s).inUse = s.avail + s.inUse

end Autoprize

namespace Autoprize

structure PArenaBumpBounds6Sem where
  avail : Nat
  inUse : Nat

def PArenaBumpBounds6Acquire (s : PArenaBumpBounds6Sem) : PArenaBumpBounds6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PArenaBumpBounds6Release (s : PArenaBumpBounds6Sem) : PArenaBumpBounds6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PArenaBumpBounds6Sem,
    (PArenaBumpBounds6Acquire s).avail + (PArenaBumpBounds6Acquire s).inUse = s.avail + s.inUse ∧
    (PArenaBumpBounds6Release s).avail + (PArenaBumpBounds6Release s).inUse = s.avail + s.inUse

end Autoprize

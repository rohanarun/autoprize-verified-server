namespace Autoprize

structure PChaseLevDeque6Sem where
  avail : Nat
  inUse : Nat

def PChaseLevDeque6Acquire (s : PChaseLevDeque6Sem) : PChaseLevDeque6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PChaseLevDeque6Release (s : PChaseLevDeque6Sem) : PChaseLevDeque6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PChaseLevDeque6Sem,
    (PChaseLevDeque6Acquire s).avail + (PChaseLevDeque6Acquire s).inUse = s.avail + s.inUse ∧
    (PChaseLevDeque6Release s).avail + (PChaseLevDeque6Release s).inUse = s.avail + s.inUse

end Autoprize

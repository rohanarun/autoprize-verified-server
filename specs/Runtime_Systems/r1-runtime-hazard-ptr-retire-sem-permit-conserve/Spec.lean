namespace Autoprize

structure PHazardPtrRetire6Sem where
  avail : Nat
  inUse : Nat

def PHazardPtrRetire6Acquire (s : PHazardPtrRetire6Sem) : PHazardPtrRetire6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PHazardPtrRetire6Release (s : PHazardPtrRetire6Sem) : PHazardPtrRetire6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PHazardPtrRetire6Sem,
    (PHazardPtrRetire6Acquire s).avail + (PHazardPtrRetire6Acquire s).inUse = s.avail + s.inUse ∧
    (PHazardPtrRetire6Release s).avail + (PHazardPtrRetire6Release s).inUse = s.avail + s.inUse

end Autoprize

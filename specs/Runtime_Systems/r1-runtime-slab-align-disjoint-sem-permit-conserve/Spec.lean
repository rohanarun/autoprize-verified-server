namespace Autoprize

structure PSlabAlignDisjoint6Sem where
  avail : Nat
  inUse : Nat

def PSlabAlignDisjoint6Acquire (s : PSlabAlignDisjoint6Sem) : PSlabAlignDisjoint6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PSlabAlignDisjoint6Release (s : PSlabAlignDisjoint6Sem) : PSlabAlignDisjoint6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PSlabAlignDisjoint6Sem,
    (PSlabAlignDisjoint6Acquire s).avail + (PSlabAlignDisjoint6Acquire s).inUse = s.avail + s.inUse ∧
    (PSlabAlignDisjoint6Release s).avail + (PSlabAlignDisjoint6Release s).inUse = s.avail + s.inUse

end Autoprize

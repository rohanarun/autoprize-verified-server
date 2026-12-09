namespace Autoprize

structure PWgTai64nMono6Sem where
  avail : Nat
  inUse : Nat

def PWgTai64nMono6Acquire (s : PWgTai64nMono6Sem) : PWgTai64nMono6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PWgTai64nMono6Release (s : PWgTai64nMono6Sem) : PWgTai64nMono6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PWgTai64nMono6Sem,
    (PWgTai64nMono6Acquire s).avail + (PWgTai64nMono6Acquire s).inUse = s.avail + s.inUse ∧
    (PWgTai64nMono6Release s).avail + (PWgTai64nMono6Release s).inUse = s.avail + s.inUse

end Autoprize

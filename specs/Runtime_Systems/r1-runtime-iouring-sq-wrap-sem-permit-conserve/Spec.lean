namespace Autoprize

structure PIouringSqWrap6Sem where
  avail : Nat
  inUse : Nat

def PIouringSqWrap6Acquire (s : PIouringSqWrap6Sem) : PIouringSqWrap6Sem :=
  if 0 < s.avail then { avail := s.avail - 1, inUse := s.inUse + 1 } else s

def PIouringSqWrap6Release (s : PIouringSqWrap6Sem) : PIouringSqWrap6Sem :=
  if 0 < s.inUse then { avail := s.avail + 1, inUse := s.inUse - 1 } else s

def Statement : Prop :=
  ∀ s : PIouringSqWrap6Sem,
    (PIouringSqWrap6Acquire s).avail + (PIouringSqWrap6Acquire s).inUse = s.avail + s.inUse ∧
    (PIouringSqWrap6Release s).avail + (PIouringSqWrap6Release s).inUse = s.avail + s.inUse

end Autoprize
